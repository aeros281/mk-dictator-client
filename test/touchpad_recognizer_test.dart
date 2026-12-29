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
    pad.move(1, 10.5, 9, ms(0));
    expect(sink.log, ['move 1.00 -2.00']);
  });

  /// Pointer distance per finger distance for a steady swipe.
  double gainOf(double step) {
    pad.down(1, 0, 0, ms(0));
    for (var i = 1; i <= 20; i++) {
      pad.move(1, i * step, 0, ms(i * 16));
    }
    pad.up(1, ms(1000));
    return double.parse(sink.take().last.split(' ')[1]) / step / pad.speed;
  }

  test('acceleration is off unless chosen', () {
    expect(gainOf(30), closeTo(1, 0.01));
  });

  test('acceleration speeds up fast movement only', () {
    pad.acceleration = true;
    expect(gainOf(2), closeTo(1, 0.01)); // 125 px/s
    expect(gainOf(10.8), closeTo(1.75, 0.01)); // 675 px/s
    expect(gainOf(30), closeTo(2.5, 0.01)); // 1875 px/s
  });

  test('acceleration does not carry over a rest', () {
    pad.acceleration = true;
    pad.down(1, 0, 0, ms(0));
    pad.move(1, 30, 0, ms(16));
    pad.move(1, 60, 0, ms(32));
    sink.take();
    pad.move(1, 61, 0, ms(200));
    expect(sink.log, ['move 2.00 0.00']);
  });

  test('tap clicks, long press and long travel do not', () {
    tap(0);
    expect(sink.take(), ['left click']);
    pad.down(1, 0, 0, ms(1000));
    pad.up(1, ms(1300));
    pad.down(1, 0, 0, ms(2000));
    pad.move(1, 20, 0, ms(0));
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
    pad.move(1, 10, 0, ms(0));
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
    pad.move(1, 10, 0, ms(0));
    pad.up(1, ms(900));
    expect(sink.log, ['left click', 'move 20.00 0.00']);
  });

  /// Two fingers moving down together by [step] per 16 ms frame.
  Future<int> swipe(int frames, double step, {double sideways = 0}) async {
    pad.down(1, 0, 0, ms(0));
    pad.down(2, 50, 0, ms(0));
    for (var i = 1; i <= frames; i++) {
      pad.move(1, i * sideways, i * step, ms(i * 16));
      pad.move(2, 50 + i * sideways, i * step, ms(i * 16));
      await Future<void>.microtask(() {});
    }
    return frames * 16;
  }

  /// Vertical notches of each logged scroll step.
  List<double> steps(List<String> log) => [
    for (final line in log)
      if (line != 'scroll end') double.parse(line.split(' ').last),
  ];
  double sum(List<double> values) => values.fold(0, (a, b) => a + b);

  test(
    'fingers scroll as one, and the last does not move the pointer',
    () async {
      await swipe(5, 2);
      // The first step includes the movement that might have been a tap. The
      // other finger's share of a frame joins it.
      expect(sink.take(), [
        'scroll 0.00 -0.24',
        'scroll 0.00 -0.08',
        'scroll 0.00 -0.08',
      ]);
      // They rested before lifting, so there is no glide.
      pad.up(1, ms(300));
      pad.move(2, 80, 80, ms(310));
      pad.up(2, ms(400));
      expect(sink.log, ['scroll end']);
    },
  );

  test('fast fingers scroll further over the same distance', () async {
    await swipe(50, 2);
    final slow = sum(steps(sink.take()));
    expect(slow, closeTo(-4, 0.01));
    pad.reset();
    sink.take();
    await swipe(5, 20);
    expect(sum(steps(sink.take())), lessThan(slow * 1.5));
  });

  test('scrolling can be reversed', () async {
    pad.reverseScroll = true;
    await swipe(1, 25);
    expect(sink.log, ['scroll 0.00 1.00']);
  });

  test('movement not yet sent is not lost when the fingers lift', () {
    pad.down(1, 0, 0, ms(0));
    pad.down(2, 50, 0, ms(0));
    pad.move(1, 0, 25, ms(16));
    pad.up(1, ms(17));
    expect(sink.log, ['scroll 0.00 -0.50', 'scroll end']);
  });

  test('sideways jitter is dropped, a diagonal scroll is not', () async {
    await swipe(1, 25, sideways: 6);
    expect(sink.take(), ['scroll 0.00 -1.00']);
    pad.reset();
    sink.take();
    await swipe(1, 25, sideways: 25);
    expect(sink.log, ['scroll -1.00 -1.00']);
  });

  testWidgets('a flick glides to a stop', (tester) async {
    final end = await swipe(8, 10); // 625 px/s: 25 notches/s, 1.45x
    pad.up(1, ms(end + 5));
    pad.up(2, ms(end + 10));
    sink.take();
    await tester.pump(const Duration(seconds: 4));
    final log = sink.take();
    expect(log.last, 'scroll end');
    final glide = steps(log);
    expect(glide.first, closeTo(-25 * 1.45 * 0.016, 0.03));
    for (var i = 1; i < glide.length; i++) {
      expect(glide[i], greaterThanOrEqualTo(glide[i - 1]));
    }
    expect(sum(glide), closeTo(-25 * 1.45 * 0.5, 0.6));
  });

  testWidgets('a touch stops a glide without clicking', (tester) async {
    final end = await swipe(8, 16);
    pad.up(1, ms(end));
    pad.up(2, ms(end));
    await tester.pump(ms(50));
    sink.take();
    pad.down(3, 0, 0, ms(end + 50));
    pad.up(3, ms(end + 90));
    await tester.pump(const Duration(seconds: 1));
    expect(sink.log, ['scroll end']);
  });

  testWidgets('a reset stops a glide', (tester) async {
    final end = await swipe(8, 16);
    pad.up(1, ms(end));
    pad.up(2, ms(end));
    sink.take();
    pad.reset();
    await tester.pump(const Duration(seconds: 1));
    expect(sink.log, ['scroll end']);
  });

  test('a cancelled touch releases a drag and never clicks', () {
    tap(0);
    pad.down(1, 0, 0, ms(200));
    pad.move(1, 10, 0, ms(0));
    sink.take();
    pad.reset();
    expect(sink.take(), ['left release']);
    // The finger is still on the glass but no longer counts.
    pad.move(1, 50, 50, ms(0));
    pad.up(1, ms(300));

    pad.down(1, 0, 0, ms(1000));
    pad.down(2, 50, 0, ms(1010));
    pad.cancel(1);
    pad.up(2, ms(1050));
    expect(sink.log, isEmpty);
  });
}
