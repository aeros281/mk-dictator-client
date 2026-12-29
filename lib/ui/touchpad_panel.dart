import 'dart:math' as math;

import 'package:material_ui/material_ui.dart' hide Action;

import '../input/input_sink.dart';
import '../input/touchpad_recognizer.dart';
import '../l10n/app_localizations.dart';

class TouchpadPanel extends StatelessWidget {
  const TouchpadPanel({super.key, required this.sink, required this.touchpad});

  final InputSink sink;
  final TouchpadRecognizer touchpad;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    // Touches near the edge belong to Android's back gesture.
    final edges = MediaQuery.systemGestureInsetsOf(context);
    return Padding(
      padding: EdgeInsets.fromLTRB(
        math.max(12, edges.left),
        12,
        math.max(12, edges.right),
        12,
      ),
      child: Column(
        children: [
          Expanded(child: _Pad(touchpad, hint: l10n.touchpadHint)),
          const SizedBox(height: 8),
          SizedBox(
            height: 56,
            child: Row(
              spacing: 8,
              children: [
                Expanded(
                  flex: 2,
                  child: _MouseButton(
                    sink,
                    Button.BUTTON_LEFT,
                    l10n.leftButton,
                  ),
                ),
                Expanded(
                  child: _MouseButton(
                    sink,
                    Button.BUTTON_MIDDLE,
                    l10n.middleButton,
                  ),
                ),
                Expanded(
                  flex: 2,
                  child: _MouseButton(
                    sink,
                    Button.BUTTON_RIGHT,
                    l10n.rightButton,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

/// A raw [Listener]: a GestureDetector waits for a movement threshold, which
/// makes the pointer feel late and loses small movements.
class _Pad extends StatefulWidget {
  const _Pad(this.touchpad, {required this.hint});

  final TouchpadRecognizer touchpad;
  final String hint;

  @override
  State<_Pad> createState() => _PadState();
}

class _PadState extends State<_Pad> {
  Size? _size;

  @override
  void dispose() {
    widget.touchpad.reset();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final pad = widget.touchpad;
    final colors = Theme.of(context).colorScheme;
    return LayoutBuilder(
      builder: (context, constraints) {
        // A fold or rotation moved the pad under the fingers.
        if (_size != null && _size != constraints.biggest) pad.reset();
        _size = constraints.biggest;
        return Listener(
          behavior: HitTestBehavior.opaque,
          // Global positions, so the pad's own movement is not a gesture.
          onPointerDown: (e) =>
              pad.down(e.pointer, e.position.dx, e.position.dy, e.timeStamp),
          onPointerMove: (e) =>
              pad.move(e.pointer, e.position.dx, e.position.dy, e.timeStamp),
          onPointerUp: (e) => pad.up(e.pointer, e.timeStamp),
          onPointerCancel: (e) => pad.cancel(e.pointer),
          child: DecoratedBox(
            decoration: BoxDecoration(
              color: colors.surfaceContainerHigh,
              borderRadius: BorderRadius.circular(16),
            ),
            child: Center(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Text(
                  widget.hint,
                  textAlign: TextAlign.center,
                  overflow: TextOverflow.fade,
                  style: TextStyle(color: colors.outline),
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}

/// Stays pressed while touched, so it can hold a drag for the other hand.
class _MouseButton extends StatefulWidget {
  const _MouseButton(this.sink, this.button, this.label);

  final InputSink sink;
  final Button button;
  final String label;

  @override
  State<_MouseButton> createState() => _MouseButtonState();
}

class _MouseButtonState extends State<_MouseButton> {
  int? _finger;

  void _press(PointerDownEvent event) {
    if (_finger != null) return;
    setState(() => _finger = event.pointer);
    widget.sink.button(widget.button, Action.ACTION_PRESS);
  }

  void _release(PointerEvent event) {
    if (event.pointer != _finger) return;
    setState(() => _finger = null);
    widget.sink.button(widget.button, Action.ACTION_RELEASE);
  }

  @override
  void dispose() {
    if (_finger != null) {
      widget.sink.button(widget.button, Action.ACTION_RELEASE);
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return Semantics(
      button: true,
      label: widget.label,
      onTap: () => widget.sink.button(widget.button, Action.ACTION_CLICK),
      child: Listener(
        behavior: HitTestBehavior.opaque,
        onPointerDown: _press,
        onPointerUp: _release,
        onPointerCancel: _release,
        child: DecoratedBox(
          decoration: BoxDecoration(
            color: _finger == null ? colors.secondaryContainer : colors.primary,
            borderRadius: BorderRadius.circular(12),
          ),
          child: const SizedBox.expand(),
        ),
      ),
    );
  }
}
