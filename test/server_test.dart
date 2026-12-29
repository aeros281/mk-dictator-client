// Runs against the real server in --dry-run mode, which prints every event.
// Skipped if ../mk-dictator has not been built.
import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:mkdictator/input/input_sink.dart';
import 'package:mkdictator/input/keys.dart';
import 'package:mkdictator/input/touchpad_recognizer.dart';
import 'package:mkdictator/macros/macro.dart';
import 'package:mkdictator/macros/macro_runner.dart';
import 'package:mkdictator/remote/remote_client.dart';
import 'package:mkdictator/remote/server_address.dart';

String? findServer() {
  final suffix = Platform.isWindows ? '.exe' : '';
  for (final profile in ['release', 'debug']) {
    final file = File('../mk-dictator/target/$profile/mk-dictator$suffix');
    if (file.existsSync()) return file.path;
  }
  return null;
}

Future<void> until(bool Function() done, String what) async {
  final clock = Stopwatch()..start();
  while (!done()) {
    if (clock.elapsed > const Duration(seconds: 8)) fail('Timed out: $what');
    await Future<void>.delayed(const Duration(milliseconds: 10));
  }
}

Future<int> freePort() async {
  final socket = await ServerSocket.bind(InternetAddress.loopbackIPv4, 0);
  final port = socket.port;
  await socket.close();
  return port;
}

void main() {
  final path = findServer();
  final skip = path == null ? 'server not built' : null;
  late int port;
  late Process server;
  late RemoteClient client;
  final output = <String>[];

  Future<void> start([List<String> extra = const []]) async {
    server = await Process.start(path!, [
      '--dry-run',
      '--bind',
      '127.0.0.1',
      '--port',
      '$port',
      ...extra,
    ]);
    server.stdout
        .transform(utf8.decoder)
        .transform(const LineSplitter())
        .listen(output.add);
    unawaited(server.stderr.drain<void>());
  }

  Future<void> connected() => until(() => client.connected, 'connect');
  Future<void> printed(String text) =>
      until(() => output.any((l) => l.contains(text)), 'output "$text"');

  setUp(() async {
    output.clear();
    port = await freePort();
    client = RemoteClient();
  });
  tearDown(() async {
    client.dispose();
    server.kill();
    await server.exitCode;
  });

  Future<double> movedX() async {
    // Let the repeated datagrams arrive too.
    await Future<void>.delayed(const Duration(milliseconds: 200));
    return output
        .map(RegExp(r'Move \{ dx: (-?[\d.]+)').firstMatch)
        .nonNulls
        .fold<double>(0, (sum, m) => sum + double.parse(m[1]!));
  }

  test('sends motion over UDP and everything else in order', () async {
    await start();
    client.connect(ServerAddress('127.0.0.1', port));
    await connected();
    expect(client.usingUdp, isTrue);
    expect(client.platform, anyOf('windows', 'linux'));

    for (var i = 0; i < 20; i++) {
      client.moveBy(1.5, 0);
    }
    client.button(Button.BUTTON_LEFT, Action.ACTION_CLICK);
    client.tapKey(0x70006, modifiers: [Keys.control]);
    client.type('việt 😀', backspaces: 2, enter: true);
    await printed('việt 😀');
    expect(await movedX(), closeTo(30, 0.001));
    await until(() => client.latency.value != null, 'pong');
  }, skip: skip);

  test('a flick reaches the server as one steady scroll', () async {
    await start();
    client.connect(ServerAddress('127.0.0.1', port));
    await connected();
    final pad = TouchpadRecognizer(client);
    Duration at(int frame) => Duration(milliseconds: frame * 16);
    pad.down(1, 0, 0, at(0));
    pad.down(2, 50, 0, at(0));
    for (var i = 1; i <= 8; i++) {
      pad.move(1, 0, i * 16, at(i));
      pad.move(2, 50, i * 16, at(i));
      await Future<void>.delayed(at(1));
    }
    pad.up(1, at(8));
    pad.up(2, at(8));
    await printed('finish: true');
    final scrolls = output.where((l) => l.contains('Scroll')).toList();
    expect(scrolls.where((l) => l.contains('finish: true')), hasLength(1));
    expect(scrolls.last, contains('finish: true'));
    final total = scrolls
        .map(RegExp(r'dy: (-?[\d.]+)').firstMatch)
        .nonNulls
        .fold<double>(0, (sum, m) => sum + double.parse(m[1]!));
    // 5.1 notches of finger movement, accelerated, then the glide.
    expect(total, inInclusiveRange(-50, -30));
  }, skip: skip);

  test('falls back to the WebSocket when the server has no UDP', () async {
    await start(['--no-udp']);
    client.connect(ServerAddress('127.0.0.1', port));
    await connected();
    expect(client.usingUdp, isFalse);
    client.moveBy(3, 0);
    client.moveBy(4, 0);
    await printed('Move');
    expect(await movedX(), closeTo(7, 0.001));
  }, skip: skip);

  test('turning UDP off starts a new session on the WebSocket', () async {
    await start();
    client.connect(ServerAddress('127.0.0.1', port));
    await connected();
    client.useUdp = false;
    expect(client.connected, isFalse);
    await connected();
    expect(client.usingUdp, isFalse);
  }, skip: skip);

  test('reconnects after the server restarts', () async {
    await start();
    client.connect(ServerAddress('127.0.0.1', port));
    await connected();
    server.kill();
    await server.exitCode;
    await until(() => !client.connected, 'disconnect');
    expect(client.type('lost'), isFalse);
    await start();
    await connected();
    client.moveBy(5, 0);
    client.button(Button.BUTTON_LEFT, Action.ACTION_CLICK);
    await printed('Button');
    expect(await movedX(), closeTo(5, 0.001));
  }, skip: skip);

  test('a macro reaches the server in order', () async {
    await start();
    client.connect(ServerAddress('127.0.0.1', port));
    await connected();
    final runner = MacroRunner(client);
    addTearDown(runner.dispose);
    output.clear();
    final finished = await runner.run(
      const Macro(
        name: 'Youtube',
        steps: [
          PressStep(character: 'T', modifiers: [Keys.control]),
          TextStep('youtube.com'),
          PressStep(usage: Keys.enter),
        ],
      ),
    );
    expect(finished, isTrue);
    client.type('END');
    await printed('END');
    final text = output.indexWhere((l) => l.contains('youtube.com'));
    // A press and a release for each key.
    expect(output.take(text).where((l) => l.contains('Key')), hasLength(4));
    expect(output.skip(text).where((l) => l.contains('Key')), hasLength(2));
  }, skip: skip);

  test('long text is split and arrives whole', () async {
    await start();
    client.connect(ServerAddress('127.0.0.1', port));
    await connected();
    final errors = <String>[];
    client.errors.listen(errors.add);
    client.type('ệ' * 25000);
    client.type('END');
    await printed('END');
    final count = output
        .where((l) => l.contains('Text'))
        .fold<int>(0, (sum, l) => sum + 'ệ'.allMatches(l).length);
    expect(count, 25000);
    expect(errors, isEmpty);
  }, skip: skip);
}
