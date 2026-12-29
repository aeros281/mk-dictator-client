import 'dart:async';

import 'package:material_ui/material_ui.dart';

import '../input/keyboard_controller.dart';
import '../input/keys.dart';
import '../l10n/app_localizations.dart';
import 'key_names.dart';

class KeyboardPanel extends StatefulWidget {
  const KeyboardPanel({
    super.key,
    required this.keyboard,
    required this.platform,
  });

  final KeyboardController keyboard;

  /// "windows" or "linux", for the name of the Win/Super key.
  final String platform;

  @override
  State<KeyboardPanel> createState() => _KeyboardPanelState();
}

class _KeyboardPanelState extends State<KeyboardPanel> {
  bool _enterAfter = false;

  KeyboardController get _keyboard => widget.keyboard;

  void _send() {
    final l10n = AppLocalizations.of(context);
    if (_keyboard.batch.text.isEmpty && !_enterAfter) return;
    if (!_keyboard.sendBatch(enter: _enterAfter)) {
      ScaffoldMessenger.of(context)
        ..hideCurrentSnackBar()
        ..showSnackBar(SnackBar(content: Text(l10n.notSent)));
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return ListView(
      padding: const EdgeInsets.all(12),
      children: [
        TextField(
          controller: _keyboard.live,
          // The keyboard app must not learn what may be a password.
          enableIMEPersonalizedLearning: false,
          // It would rewrite commands and passwords that were already sent.
          autocorrect: false,
          textInputAction: TextInputAction.send,
          onEditingComplete: _keyboard.enter, // Keeps the focus.
          decoration: InputDecoration(
            border: const OutlineInputBorder(),
            labelText: l10n.liveLabel,
            floatingLabelBehavior: FloatingLabelBehavior.always,
            helperText: l10n.liveHelp,
          ),
        ),
        const SizedBox(height: 12),
        ListenableBuilder(
          listenable: _keyboard,
          builder: (context, _) => Wrap(
            spacing: 8,
            children: [
              for (final usage in Keys.modifiers)
                // Holding it presses the key by itself, to open the menu.
                GestureDetector(
                  onLongPress: () => _keyboard.tapKey(usage),
                  child: FilterChip(
                    label: Text(keyName(l10n, usage, widget.platform)),
                    showCheckmark: false,
                    selected: _keyboard.isActive(usage),
                    onSelected: (_) => _keyboard.toggleModifier(usage),
                  ),
                ),
            ],
          ),
        ),
        const SizedBox(height: 4),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: [
            _KeyButton(_keyboard, Keys.escape, text: 'Esc'),
            _KeyButton(_keyboard, Keys.tab, text: 'Tab'),
            _KeyButton(_keyboard, Keys.enter, text: 'Enter'),
            _KeyButton(
              _keyboard,
              Keys.backspace,
              icon: Icons.backspace_outlined,
              text: l10n.keyBackspace,
            ),
            _KeyButton(_keyboard, Keys.delete, text: 'Del'),
            _KeyButton(_keyboard, Keys.home, text: 'Home'),
            _KeyButton(_keyboard, Keys.end, text: 'End'),
            _KeyButton(_keyboard, Keys.pageUp, text: 'PgUp'),
            _KeyButton(_keyboard, Keys.pageDown, text: 'PgDn'),
            _KeyButton(
              _keyboard,
              Keys.left,
              icon: Icons.arrow_back,
              text: l10n.keyLeft,
            ),
            _KeyButton(
              _keyboard,
              Keys.up,
              icon: Icons.arrow_upward,
              text: l10n.keyUp,
            ),
            _KeyButton(
              _keyboard,
              Keys.down,
              icon: Icons.arrow_downward,
              text: l10n.keyDown,
            ),
            _KeyButton(
              _keyboard,
              Keys.right,
              icon: Icons.arrow_forward,
              text: l10n.keyRight,
            ),
          ],
        ),
        const SizedBox(height: 16),
        _KeyRows(
          perRow: 6,
          children: [
            for (var i = 0; i < 12; i++)
              _KeyButton(
                _keyboard,
                Keys.f1 + i,
                text: 'F${i + 1}',
                compact: true,
              ),
          ],
        ),
        const SizedBox(height: 16),
        _KeyRows(
          perRow: 4,
          children: [
            for (final (usage, icon, text, repeats) in [
              (
                Keys.previousTrack,
                Icons.skip_previous,
                l10n.keyPreviousTrack,
                false,
              ),
              (Keys.playPause, Icons.play_arrow, l10n.keyPlayPause, false),
              (Keys.nextTrack, Icons.skip_next, l10n.keyNextTrack, false),
              (Keys.mute, Icons.volume_off, l10n.keyMute, false),
              (Keys.volumeDown, Icons.volume_down, l10n.keyVolumeDown, true),
              (Keys.volumeUp, Icons.volume_up, l10n.keyVolumeUp, true),
              (
                Keys.brightnessDown,
                Icons.brightness_low,
                l10n.keyBrightnessDown,
                true,
              ),
              (
                Keys.brightnessUp,
                Icons.brightness_high,
                l10n.keyBrightnessUp,
                true,
              ),
            ])
              _KeyButton(
                _keyboard,
                usage,
                icon: icon,
                text: text,
                system: true,
                repeats: repeats,
                compact: true,
              ),
          ],
        ),
        const SizedBox(height: 20),
        TextField(
          controller: _keyboard.batch,
          enableIMEPersonalizedLearning: false,
          keyboardType: TextInputType.multiline,
          minLines: 3,
          maxLines: 8,
          decoration: InputDecoration(
            border: const OutlineInputBorder(),
            labelText: l10n.batchLabel,
            alignLabelWithHint: true,
          ),
        ),
        Row(
          children: [
            Expanded(
              child: CheckboxListTile(
                contentPadding: EdgeInsets.zero,
                controlAffinity: ListTileControlAffinity.leading,
                title: Text(l10n.enterAfter),
                value: _enterAfter,
                onChanged: (value) => setState(() => _enterAfter = value!),
              ),
            ),
            FilledButton.icon(
              onPressed: _send,
              icon: const Icon(Icons.send),
              label: Text(l10n.send),
            ),
          ],
        ),
      ],
    );
  }
}

/// Keys of equal width: two rows, or one where there is room.
class _KeyRows extends StatelessWidget {
  const _KeyRows({required this.perRow, required this.children});

  static const _oneRowWidth = 560.0;

  /// Half the number of keys.
  final int perRow;
  final List<Widget> children;

  @override
  Widget build(BuildContext context) => LayoutBuilder(
    builder: (context, constraints) {
      final count = constraints.maxWidth >= _oneRowWidth
          ? children.length
          : perRow;
      return Column(
        spacing: 8,
        children: [
          for (var i = 0; i < children.length; i += count)
            Row(
              spacing: 6,
              children: [
                for (final key in children.skip(i).take(count))
                  Expanded(child: key),
              ],
            ),
        ],
      );
    },
  );
}

/// Clicks once when tapped and repeats while held, like a real keyboard.
class _KeyButton extends StatefulWidget {
  const _KeyButton(
    this.keyboard,
    this.usage, {
    required this.text,
    this.icon,
    this.system = false,
    this.repeats = true,
    this.compact = false,
  });

  final KeyboardController keyboard;
  final int usage;
  final String text;
  final IconData? icon;

  /// Media and brightness keys, which leave the typed text alone.
  final bool system;
  final bool repeats;

  /// Takes the width it is given instead of asking for its own.
  final bool compact;

  @override
  State<_KeyButton> createState() => _KeyButtonState();
}

class _KeyButtonState extends State<_KeyButton> {
  Timer? _repeat;

  void _click() {
    if (widget.system) {
      widget.keyboard.tapSystemKey(widget.usage);
      return;
    }
    widget.keyboard.tapKey(widget.usage);
    // The computer's text no longer matches the live field.
    widget.keyboard.resetLive();
  }

  void _stop() {
    _repeat?.cancel();
    _repeat = null;
  }

  @override
  void dispose() {
    _stop();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final icon = widget.icon;
    return GestureDetector(
      onLongPressStart: !widget.repeats
          ? null
          : (_) {
              _click();
              _repeat = Timer.periodic(
                const Duration(milliseconds: 50),
                (_) => _click(),
              );
            },
      // Any handler here would swallow a long press of a key without repeat.
      onLongPressEnd: widget.repeats ? (_) => _stop() : null,
      onLongPressCancel: widget.repeats ? _stop : null,
      child: FilledButton.tonal(
        style: FilledButton.styleFrom(
          minimumSize: Size(widget.compact ? 0 : 56, 44),
          padding: EdgeInsets.symmetric(horizontal: widget.compact ? 2 : 12),
        ),
        onPressed: _click,
        child: icon == null
            ? Text(widget.text)
            : Icon(icon, semanticLabel: widget.text),
      ),
    );
  }
}
