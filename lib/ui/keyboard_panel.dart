import 'dart:async';

import 'package:material_ui/material_ui.dart';

import '../input/keyboard_controller.dart';
import '../input/keys.dart';
import '../l10n/app_localizations.dart';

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
              for (final (label, usage) in [
                ('Ctrl', Keys.control),
                ('Shift', Keys.shift),
                ('Alt', Keys.alt),
                (widget.platform == 'linux' ? 'Super' : 'Win', Keys.meta),
              ])
                // Holding it presses the key by itself, to open the menu.
                GestureDetector(
                  onLongPress: () => _keyboard.tapKey(usage),
                  child: FilterChip(
                    label: Text(label),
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

/// Clicks once when tapped and repeats while held, like a real keyboard.
class _KeyButton extends StatefulWidget {
  const _KeyButton(this.keyboard, this.usage, {required this.text, this.icon});

  final KeyboardController keyboard;
  final int usage;
  final String text;
  final IconData? icon;

  @override
  State<_KeyButton> createState() => _KeyButtonState();
}

class _KeyButtonState extends State<_KeyButton> {
  Timer? _repeat;

  void _click() {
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
      onLongPressStart: (_) {
        _click();
        _repeat = Timer.periodic(
          const Duration(milliseconds: 50),
          (_) => _click(),
        );
      },
      onLongPressEnd: (_) => _stop(),
      onLongPressCancel: _stop,
      child: FilledButton.tonal(
        style: FilledButton.styleFrom(
          minimumSize: const Size(56, 44),
          padding: const EdgeInsets.symmetric(horizontal: 12),
        ),
        onPressed: _click,
        child: icon == null
            ? Text(widget.text)
            : Icon(icon, semanticLabel: widget.text),
      ),
    );
  }
}
