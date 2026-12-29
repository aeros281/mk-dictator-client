import 'dart:async';
import 'dart:io';
import 'dart:math' as math;

import 'package:fixnum/fixnum.dart';
import 'package:flutter/foundation.dart';

import '../gen/mkdictator/v1/input.pb.dart' as pb;
import '../input/input_sink.dart';
import '../input/keys.dart';
import 'server_address.dart';
import 'udp_motion.dart';

enum LinkState { idle, connecting, connected, waiting }

/// The connection to one server, kept open until [disconnect].
///
/// Listeners hear about state changes only; [latency] changes separately, so
/// that a ping does not rebuild the interface.
class RemoteClient extends ChangeNotifier implements InputSink {
  RemoteClient({this._useUdp = true});

  static const protocolVersion = 1;
  static const maxTextLength = 10000;
  static const _timeout = Duration(seconds: 5);
  static const _pingInterval = Duration(seconds: 2);
  static const _resumeTimeout = Duration(seconds: 2);
  static const _firstRetry = Duration(milliseconds: 500);
  static const _lastRetry = Duration(seconds: 5);

  final latency = ValueNotifier<Duration?>(null);
  final _errors = StreamController<String>.broadcast();

  bool _useUdp;
  bool _suspended = false;
  bool _disposed = false;
  ServerAddress? _address;
  LinkState _state = LinkState.idle;

  /// Increases with every attempt, so late callbacks of old ones are ignored.
  int _attempt = 0;
  Duration _retryDelay = _firstRetry;
  Timer? _retry;
  WebSocket? _socket;
  pb.Welcome? _welcome;
  RawDatagramSocket? _udpSocket;
  InternetAddress? _serverIp;
  UdpMotion? _motion;

  Timer? _pingTimer;
  Timer? _pongDeadline;
  final _pingClock = Stopwatch();
  int _nonce = 0;

  ServerAddress? get address => _address;
  LinkState get state => _state;
  bool get connected => _state == LinkState.connected;

  /// Whether motion of this session goes over UDP.
  bool get usingUdp => _motion != null;

  /// "windows" or "linux"; kept while reconnecting.
  String get platform => _welcome?.platform ?? '';
  bool get versionMatches =>
      _welcome == null || _welcome!.protocolVersion == protocolVersion;

  /// Messages from the server about rejected input.
  Stream<String> get errors => _errors.stream;

  void connect(ServerAddress address) {
    if (address != _address) _welcome = null;
    _address = address;
    _reconnectNow();
  }

  void disconnect() {
    _address = null;
    _drop();
    _setState(LinkState.idle);
  }

  /// Starts a new session if it changes: motion channels must not be mixed.
  set useUdp(bool value) {
    if (value == _useUdp) return;
    _useUdp = value;
    if (_address != null) _reconnectNow();
  }

  /// The app is no longer in front: hold nothing and stop reconnecting.
  void suspend() {
    _suspended = true;
    releaseAll();
    _retry?.cancel();
  }

  void resume() {
    if (!_suspended) return;
    _suspended = false;
    if (_address == null) return;
    if (connected) {
      // The connection may have died while the app was asleep.
      _ping(_resumeTimeout);
    } else if (_state == LinkState.waiting) {
      _reconnectNow();
    }
  }

  // ---- Input ----

  @override
  void moveBy(double dx, double dy) {
    if (!connected) return;
    final motion = _motion;
    if (motion != null) {
      motion.moveBy(dx, dy);
    } else {
      _send([
        pb.Event(
          pointerMove: pb.PointerMove(dx: dx, dy: dy),
        ),
      ]);
    }
  }

  @override
  void button(Button button, Action action) => _send([
    pb.Event(
      pointerButton: pb.PointerButton(
        button: button,
        action: action,
        motion: _motion?.totals,
      ),
    ),
  ]);

  @override
  void scroll(double dx, double dy, {bool finish = false}) => _send([
    pb.Event(
      scroll: pb.Scroll(dx: dx, dy: dy, finish: finish),
    ),
  ]);

  @override
  bool tapKey(int usage, {Iterable<int> modifiers = const []}) {
    final held = modifiers.toList();
    return _send([
      for (final m in held) _key(m, Action.ACTION_PRESS),
      _key(usage, Action.ACTION_CLICK),
      for (final m in held.reversed) _key(m, Action.ACTION_RELEASE),
    ]);
  }

  @override
  bool type(String text, {int backspaces = 0, bool enter = false}) {
    if (!connected) return false;
    // Several packets, each well under the server's 64 KiB limit.
    const keysPerPacket = 1000;
    for (var left = backspaces; left > 0; left -= keysPerPacket) {
      _send([
        for (var i = 0; i < math.min(left, keysPerPacket); i++)
          _key(Keys.backspace, Action.ACTION_CLICK),
      ]);
    }
    for (final part in splitText(text)) {
      _send([pb.Event(text: pb.Text(text: part))]);
    }
    if (enter) _send([_key(Keys.enter, Action.ACTION_CLICK)]);
    return true;
  }

  void releaseAll() => _send([pb.Event(releaseAll: pb.ReleaseAll())]);

  /// Parts of at most [maxTextLength] code points.
  static Iterable<String> splitText(String text) sync* {
    final runes = text.runes.toList();
    for (var start = 0; start < runes.length; start += maxTextLength) {
      final end = math.min(start + maxTextLength, runes.length);
      yield String.fromCharCodes(runes, start, end);
    }
  }

  static pb.Event _key(int usage, Action action) => pb.Event(
    key: pb.Key(hidUsage: usage, action: action),
  );

  bool _send(List<pb.Event> events) {
    final socket = _socket;
    if (!connected || socket == null || socket.readyState != WebSocket.open) {
      return false;
    }
    socket.add(pb.ClientPacket(events: events).writeToBuffer());
    return true;
  }

  // ---- Connection ----

  void _reconnectNow() {
    _retryDelay = _firstRetry;
    _drop();
    unawaited(_open(_address!));
  }

  Future<void> _open(ServerAddress address) async {
    final attempt = _attempt;
    _setState(LinkState.connecting);
    try {
      final ip = await _resolve(address.host).timeout(_timeout);
      if (attempt != _attempt) return;
      // Both channels must come from the same address, so use the resolved IP
      // for both instead of the name.
      final url = Uri(
        scheme: 'ws',
        host: ip.address,
        port: address.port,
        path: '/ws',
      );
      final opening = WebSocket.connect(
        url.toString(),
        compression: CompressionOptions.compressionOff,
      );
      final socket = await opening.timeout(
        _timeout,
        onTimeout: () {
          opening.then((late) => late.close(), onError: (_) {});
          throw TimeoutException('connect');
        },
      );
      if (attempt != _attempt) {
        unawaited(socket.close());
        return;
      }
      _serverIp = ip;
      _socket = socket;
      if (_useUdp) await _bindUdp(attempt);
      if (attempt != _attempt) return;
      // Covers a server that accepts the connection but sends no welcome.
      _pongDeadline = Timer(_timeout, _lost);
      socket.listen(
        (data) {
          if (attempt == _attempt) _onMessage(data);
        },
        onError: (_) {},
        onDone: () {
          if (attempt == _attempt) _lost();
        },
      );
    } on Object {
      if (attempt == _attempt) _lost();
    }
  }

  static Future<InternetAddress> _resolve(String host) async {
    final literal = InternetAddress.tryParse(host);
    if (literal != null) return literal;
    final found = await InternetAddress.lookup(host);
    return found.firstWhere(
      (a) => a.type == InternetAddressType.IPv4,
      orElse: () => found.first,
    );
  }

  /// Without a UDP socket, motion simply goes over the WebSocket.
  Future<void> _bindUdp(int attempt) async {
    try {
      final any = _serverIp!.type == InternetAddressType.IPv6
          ? InternetAddress.anyIPv6
          : InternetAddress.anyIPv4;
      final socket = await RawDatagramSocket.bind(any, 0);
      if (attempt != _attempt) return socket.close();
      _udpSocket = socket;
      socket.listen(
        (_) {},
        onError: (_) {},
        // The OS can close it, for example when the network changes.
        onDone: () {
          if (attempt == _attempt && identical(_udpSocket, socket)) {
            _udpSocket = null;
            unawaited(_bindUdp(attempt));
          }
        },
      );
    } on SocketException {
      _udpSocket = null;
    }
  }

  void _onMessage(Object? data) {
    if (data is! List<int>) return;
    final pb.ServerPacket packet;
    try {
      packet = pb.ServerPacket.fromBuffer(data);
    } on Object {
      return;
    }
    switch (packet.whichKind()) {
      case pb.ServerPacket_Kind.welcome:
        _onWelcome(packet.welcome);
      case pb.ServerPacket_Kind.pong:
        _onPong(packet.pong.nonce);
      case pb.ServerPacket_Kind.error:
        _errors.add(packet.error.message);
      case pb.ServerPacket_Kind.notSet:
    }
  }

  void _onWelcome(pb.Welcome welcome) {
    _pongDeadline?.cancel();
    _pongDeadline = null;
    _welcome = welcome;
    _retryDelay = _firstRetry;
    if (_udpSocket != null && welcome.udpPort != 0) {
      _motion = UdpMotion(welcome.sessionId, _sendDatagram);
    }
    _setState(LinkState.connected);
    _ping(_timeout);
    _pingTimer = Timer.periodic(_pingInterval, (_) => _ping(_timeout));
  }

  void _sendDatagram(List<int> datagram) {
    try {
      _udpSocket?.send(datagram, _serverIp!, _welcome!.udpPort);
    } on SocketException {
      // The totals are cumulative, so a later datagram covers this one.
    }
  }

  void _ping(Duration timeout) {
    if (_pongDeadline != null) return;
    _nonce++;
    _pingClock
      ..reset()
      ..start();
    _pongDeadline = Timer(timeout, _lost);
    _send([pb.Event(ping: pb.Ping(nonce: Int64(_nonce)))]);
  }

  void _onPong(Int64 nonce) {
    if (nonce != Int64(_nonce)) return;
    _pongDeadline?.cancel();
    _pongDeadline = null;
    latency.value = _pingClock.elapsed;
  }

  void _lost() {
    _drop();
    _setState(LinkState.waiting);
    if (_suspended) return;
    _retry = Timer(_retryDelay, () => unawaited(_open(_address!)));
    _retryDelay = _retryDelay * 2 > _lastRetry ? _lastRetry : _retryDelay * 2;
  }

  /// Ends the current attempt or session. The server then releases everything.
  void _drop() {
    _attempt++;
    _retry?.cancel();
    _pingTimer?.cancel();
    _pongDeadline?.cancel();
    _pongDeadline = null;
    _motion?.dispose();
    _motion = null;
    final udp = _udpSocket;
    _udpSocket = null;
    udp?.close();
    final socket = _socket;
    _socket = null;
    if (socket != null) unawaited(socket.close().catchError((_) => null));
    if (!_disposed) latency.value = null;
  }

  void _setState(LinkState state) {
    if (_state == state || _disposed) return;
    _state = state;
    notifyListeners();
  }

  @override
  void dispose() {
    _disposed = true;
    _drop();
    unawaited(_errors.close());
    latency.dispose();
    super.dispose();
  }
}
