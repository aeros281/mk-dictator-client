import '../gen/mkdictator/v1/input.pbenum.dart';

export '../gen/mkdictator/v1/input.pbenum.dart' show Action, Button;

/// Receives the user's input. Implemented by the connection, faked in tests.
///
/// The `bool` results are false when there is no open connection.
abstract interface class InputSink {
  void moveBy(double dx, double dy);

  void button(Button button, Action action);

  /// In wheel notches: +x right, +y down.
  void scroll(double dx, double dy, {bool finish = false});

  /// Clicks a key while holding [modifiers].
  bool tapKey(int usage, {Iterable<int> modifiers = const []});

  /// Sends [backspaces], then [text], then Enter if [enter] is set.
  bool type(String text, {int backspaces = 0, bool enter = false});
}
