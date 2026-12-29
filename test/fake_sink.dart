import 'package:mkdictator/input/input_sink.dart';

/// Records input as short strings.
class FakeSink implements InputSink {
  final log = <String>[];
  bool open = true;

  List<String> take() {
    final taken = log.toList();
    log.clear();
    return taken;
  }

  static String _n(double v) =>
      v.toStringAsFixed(2).replaceFirst(RegExp(r'^-(?=0\.00$)'), '');

  @override
  void moveBy(double dx, double dy) => log.add('move ${_n(dx)} ${_n(dy)}');

  @override
  void button(Button button, Action action) => log.add(
    '${button.name} ${action.name}'
        .replaceAll(RegExp('BUTTON_|ACTION_'), '')
        .toLowerCase(),
  );

  @override
  void scroll(double dx, double dy, {bool finish = false}) =>
      log.add(finish ? 'scroll end' : 'scroll ${_n(dx)} ${_n(dy)}');

  @override
  bool tapKey(int usage, {Iterable<int> modifiers = const []}) {
    if (open) {
      log.add(
        [
          'key',
          ...modifiers,
          usage,
        ].map((v) => v is int ? v.toRadixString(16) : v).join(' '),
      );
    }
    return open;
  }

  @override
  bool type(String text, {int backspaces = 0, bool enter = false}) {
    if (open) log.add('type -$backspaces "$text"${enter ? ' enter' : ''}');
    return open;
  }
}
