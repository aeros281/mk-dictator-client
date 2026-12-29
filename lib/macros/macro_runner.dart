import 'package:flutter/foundation.dart';

import '../input/input_sink.dart';
import 'macro.dart';

/// Plays macros, one at a time.
///
/// Every step presses and releases its keys in one message, so stopping
/// between steps leaves nothing held.
class MacroRunner extends ChangeNotifier {
  MacroRunner(this._sink, {this.onStart});

  /// Gives the computer time to react to a step, such as opening a tab, before
  /// the next one.
  static const pause = Duration(milliseconds: 150);

  final InputSink _sink;

  /// Called after the first step was sent.
  final VoidCallback? onStart;

  Macro? _running;
  int _run = 0;

  Macro? get running => _running;

  /// False if there was no connection or the macro was stopped. Does nothing
  /// while another macro is running.
  Future<bool> run(Macro macro) async {
    if (_running != null) return true;
    final run = ++_run;
    _setRunning(macro);
    var first = true;
    for (final step in macro.steps) {
      if (!first) {
        await Future<void>.delayed(pause);
        if (run != _run) return false;
      }
      if (!_send(step)) {
        stop();
        return false;
      }
      if (first) onStart?.call();
      first = false;
    }
    _setRunning(null);
    return true;
  }

  /// Sends no further steps.
  void stop() {
    _run++;
    if (_running != null) _setRunning(null);
  }

  bool _send(MacroStep step) {
    switch (step) {
      case TextStep(:final text):
        return _sink.type(text);
      case PressStep(isPlainCharacter: true, :final character):
        return _sink.type(character);
      case PressStep(:final key, :final modifiers):
        // The editor does not save a shortcut without a key.
        return key == null || _sink.tapKey(key, modifiers: modifiers);
    }
  }

  void _setRunning(Macro? macro) {
    _running = macro;
    notifyListeners();
  }

  @override
  void dispose() {
    _run++;
    super.dispose();
  }
}
