import 'package:flutter_test/flutter_test.dart';
import 'package:mkdictator/input/touchpad_recognizer.dart';

import 'fake_sink.dart';

Duration ms(int value) => Duration(milliseconds: value);

void main() {
  late FakeSink sink;
  late TouchpadRecognizer pad;

  setUp(() {
    sink = FakeSink();
    pad = TouchpadRecognizer(sink)..speed = 2;
  });

  void tap(int at) {
    pad.down(1, 0, 0, ms(at));
    pad.up(1, ms(at + 50));
  }

  test('one finger moves at once, without a threshold', () {
    pad.down(1, 10, 10, ms(0));
    pad.move(1, 10.5, 9);
    expect(sink.log, ['move 1.00 -2.00']);
  });

  test('tap clicks, long press and long travel do not', () {
    tap(0);
    expect(sink.take(), ['left click']);
    pad.down(1, 0, 0, ms(1000));
    pad.up(1, ms(1300));
    pad.down(1, 0, 0, ms(2000));
    pad.move(1, 20, 0);
    pad.up(1, ms(2050));
    expect(sink.log, ['move 40.00 0.00']);
  });

  test('two-finger tap is a right click', () {
    pad.down(1, 0, 0, ms(0));
    pad.down(2, 50, 0, ms(10));
    pad.up(1, ms(60));
    pad.up(2, ms(70));
    expect(sink.log, ['right click']);
  });

  test('tap then drag holds the left button', () {
    tap(0);
    pad.down(1, 0, 0, ms(200));
    pad.move(1, 10, 0);
    pad.up(1, ms(900));
    expect(sink.log, [
      'left click',
      'left press',
      'move 20.00 0.00',
      'left release',
    ]);
  });

  test('a late second touch does not drag', () {
    tap(0);
    pad.down(1, 0, 0, ms(400));
    pad.move(1, 10, 0);
    pad.up(1, ms(900));
    expect(sink.log, ['left click', 'move 20.00 0.00']);
  });

  test('two fingers scroll, and the last finger does not move the pointer', () {
    pad.down(1, 0, 0, ms(0));
    pad.down(2, 50, 0, ms(10));
    pad.move(1, 0, 40);
    pad.move(2, 50, 40);
    pad.up(1, ms(300));
    pad.move(2, 80, 80);
    pad.up(2, ms(400));
    expect(
      sink.log,
      [
        'scroll 0.00 -0.50',
        'scroll 0.00 -0.50',
        'scroll end',
      ].map((s) => s.replaceAll('scroll 0.00', 'scroll -0.00')),
    );
  });

  test('scrolling can be reversed', () {
    pad.reverseScroll = true;
    pad.down(1, 0, 0, ms(0));
    pad.down(2, 50, 0, ms(10));
    pad.move(1, 0, 40);
    expect(sink.log, ['scroll 0.00 0.50']);
  });

  test('a cancelled touch releases a drag and never clicks', () {
    tap(0);
    pad.down(1, 0, 0, ms(200));
    pad.move(1, 10, 0);
    sink.take();
    pad.reset();
    expect(sink.take(), ['left release']);
    // The finger is still on the glass but no longer counts.
    pad.move(1, 50, 50);
    pad.up(1, ms(300));

    pad.down(1, 0, 0, ms(1000));
    pad.down(2, 50, 0, ms(1010));
    pad.cancel(1);
    pad.up(2, ms(1050));
    expect(sink.log, isEmpty);
  });
}
