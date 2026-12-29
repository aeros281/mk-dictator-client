import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mkdictator/input/keyboard_controller.dart';
import 'package:mkdictator/input/keys.dart';

import 'fake_sink.dart';

void main() {
  late FakeSink sink;
  late KeyboardController keyboard;

  setUp(() {
    sink = FakeSink();
    keyboard = KeyboardController(sink);
  });
  tearDown(() => keyboard.dispose());

  void enter(String text) =>
      keyboard.live.text = '${KeyboardController.placeholder}$text';

  test('sends only what changed', () {
    enter('v');
    enter('vi');
    enter('viet');
    enter('việt');
    expect(sink.log, [
      'type -0 "v"',
      'type -0 "i"',
      'type -0 "et"',
      'type -2 "ệt"',
    ]);
  });

  test('an emoji is one backspace', () {
    enter('a😀');
    enter('a');
    expect(sink.log.last, 'type -1 ""');
  });

  test('moving the cursor sends nothing', () {
    enter('abc');
    sink.take();
    keyboard.live.selection = const TextSelection.collapsed(offset: 2);
    expect(sink.log, isEmpty);
  });

  test('backspace works in an empty field, repeatedly', () {
    keyboard.live.text = '';
    keyboard.live.text = '';
    expect(sink.log, ['key 7002a', 'key 7002a']);
    expect(keyboard.live.text, KeyboardController.placeholder);
  });

  test('clearing everything removes exactly what was sent', () {
    enter('abc');
    keyboard.live.text = '';
    expect(sink.take(), ['type -0 "abc"', 'type -3 ""']);
    expect(keyboard.live.text, KeyboardController.placeholder);
    enter('d');
    expect(sink.log, ['type -0 "d"']);
  });

  test('a modifier turns the next letter into a shortcut, once', () {
    keyboard.toggleModifier(Keys.control);
    keyboard.toggleModifier(Keys.shift);
    enter('c');
    expect(sink.take(), ['key 700e0 700e1 70006']);
    expect(keyboard.isActive(Keys.control), isFalse);
    enter('c');
    expect(sink.log, ['type -0 "c"']);
  });

  test('text typed while disconnected goes out with the next change', () {
    enter('a');
    sink.open = false;
    enter('ab');
    sink.open = true;
    enter('abc');
    expect(sink.log, ['type -0 "a"', 'type -0 "bc"']);
  });

  test('enter starts a new line', () {
    enter('ls');
    keyboard.enter();
    enter('x');
    expect(sink.log, ['type -0 "ls"', 'key 70028', 'type -0 "x"']);
  });

  test('batch text is kept until a connection takes it', () {
    keyboard.batch.text = 'hello\nworld';
    sink.open = false;
    expect(keyboard.sendBatch(enter: true), isFalse);
    expect(keyboard.batch.text, 'hello\nworld');
    sink.open = true;
    expect(keyboard.sendBatch(enter: true), isTrue);
    expect(keyboard.batch.text, isEmpty);
    expect(sink.log, ['type -0 "hello\nworld" enter']);
  });
}
