import 'dart:async';

import 'package:fixnum/fixnum.dart';

import '../gen/mkdictator/v1/input.pb.dart' as pb;

/// Pointer motion for one session, sent as cumulative totals so that any later
/// datagram makes up for a lost one.
class UdpMotion {
  UdpMotion(this._sessionId, this._send);

  /// Repeats after the last movement, in case its datagram was lost.
  static const _repeats = [
    Duration(milliseconds: 20),
    Duration(milliseconds: 60),
  ];

  final Int64 _sessionId;
  final void Function(List<int> datagram) _send;
  int _seq = 0;
  double _x = 0, _y = 0;
  Timer? _repeat;

  /// For `PointerButton.motion`; null before the first movement.
  pb.MotionTotals? get totals => _seq == 0
      ? null
      : pb.MotionTotals(seq: Int64(_seq), totalX: _x, totalY: _y);

  void moveBy(double dx, double dy) {
    _x += dx;
    _y += dy;
    _sendTotals();
    _scheduleRepeat(0);
  }

  void _sendTotals() {
    _seq++;
    _send(
      pb.MotionDatagram(sessionId: _sessionId, motion: totals).writeToBuffer(),
    );
  }

  void _scheduleRepeat(int index) {
    _repeat?.cancel();
    if (index == _repeats.length) return;
    _repeat = Timer(_repeats[index], () {
      _sendTotals();
      _scheduleRepeat(index + 1);
    });
  }

  void dispose() => _repeat?.cancel();
}
