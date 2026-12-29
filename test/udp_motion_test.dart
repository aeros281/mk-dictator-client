import 'package:fixnum/fixnum.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mkdictator/gen/mkdictator/v1/input.pb.dart';
import 'package:mkdictator/remote/udp_motion.dart';

void main() {
  test('sends cumulative totals and repeats the last ones', () async {
    final sent = <MotionDatagram>[];
    final motion = UdpMotion(
      Int64(7),
      (bytes) => sent.add(MotionDatagram.fromBuffer(bytes)),
    );
    expect(motion.totals, isNull);
    motion.moveBy(1.5, 0);
    motion.moveBy(1, -2);
    await Future<void>.delayed(const Duration(milliseconds: 250));

    expect(sent.map((d) => d.sessionId), everyElement(Int64(7)));
    expect(sent.map((d) => d.motion.seq.toInt()), [1, 2, 3, 4]);
    expect(sent.map((d) => d.motion.totalX), [1.5, 2.5, 2.5, 2.5]);
    expect(motion.totals!.totalY, -2);
    motion.dispose();
  });
}
