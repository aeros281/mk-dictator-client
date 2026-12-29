import 'package:flutter/widgets.dart';

import 'input_sink.dart';
import 'keys.dart';

/// Live typing and one-shot modifiers.
///
/// Phone keyboards rewrite earlier text (autocorrect, composed accents), so
/// this compares the field with what was already sent instead of relying on
/// key events.
class KeyboardController extends ChangeNotifier {
  KeyboardController(this._sink) {
    live.addListener(_onLiveChanged);
  }

  /// Kept in the field so that Backspace changes it even when it looks empty.
  static const placeholder = '\u200b';
  static const _empty = TextEditingValue(
    text: placeholder,
    selection: TextSelection.collapsed(offset: placeholder.length),
  );

  final InputSink _sink;
  final live = TextEditingController.fromValue(_empty);
  final batch = TextEditingController();

  final _modifiers = <int>{};
  List<int> _sent = const [];
  bool _resetting = false;

  bool isActive(int modifier) => _modifiers.contains(modifier);

  void toggleModifier(int modifier) {
    if (!_modifiers.remove(modifier)) _modifiers.add(modifier);
    notifyListeners();
  }

  /// Clicks a key, applying and then clearing the modifiers.
  bool tapKey(int usage) {
    final sent = _sink.tapKey(usage, modifiers: _modifiers);
    if (_modifiers.isNotEmpty) {
      _modifiers.clear();
      notifyListeners();
    }
    return sent;
  }

  /// Clicks a media or brightness key. These do not type, so the modifiers and
  /// the live text stay as they are.
  bool tapSystemKey(int usage) => _sink.tapKey(usage);

  /// Enter in the live field, which starts a new line there too.
  void enter() {
    if (tapKey(Keys.enter)) resetLive();
  }

  /// Sends the batch field and clears it if a connection took it.
  bool sendBatch({required bool enter}) {
    if (batch.text.isEmpty && !enter) return false;
    final sent = _sink.type(batch.text, enter: enter);
    if (sent) batch.clear();
    return sent;
  }

  /// Forgets the live text without changing anything on the computer.
  void resetLive() {
    _sent = const [];
    _resetting = true;
    live.value = _empty;
    _resetting = false;
  }

  void _onLiveChanged() {
    if (_resetting) return;
    final raw = live.text;
    final now = raw.replaceAll(placeholder, '').runes.toList();

    if (now.isEmpty && _sent.isEmpty) {
      if (raw.isEmpty) {
        tapKey(Keys.backspace);
        resetLive();
      }
      return;
    }

    var same = 0;
    while (same < _sent.length &&
        same < now.length &&
        _sent[same] == now[same]) {
      same++;
    }
    final removed = _sent.length - same;
    final added = String.fromCharCodes(now, same);

    if (removed > 0 || added.isNotEmpty) {
      if (_modifiers.isNotEmpty && removed == 0) {
        final usage = Keys.forCharacter(added);
        if (usage != null) {
          tapKey(usage);
          resetLive();
          return;
        }
      }
      // If this fails, the next change sends what is missing.
      if (_sink.type(added, backspaces: removed)) _sent = now;
    }
    if (now.isEmpty && _sent.isEmpty) resetLive();
  }

  @override
  void dispose() {
    live.dispose();
    batch.dispose();
    super.dispose();
  }
}
