import 'dart:math' as math;

import 'input_sink.dart';
import 'pointer_acceleration.dart';
import 'scroll_motion.dart';

/// Turns raw touches into pointer motion, clicks, drags and scrolling.
///
/// The behaviour and values follow the server's web client.
class TouchpadRecognizer {
  TouchpadRecognizer(this._sink);

  static const tapTime = Duration(milliseconds: 220);
  static const tapSlop = 8.0;
  static const doubleTapTime = Duration(milliseconds: 250);
  static const pixelsPerNotch = 25.0;

  final InputSink _sink;
  late final _scroll = ScrollMotion(_sink);
  double speed = 1.6;
  bool acceleration = false;
  bool reverseScroll = false;

  final _fingers = <int, (double, double)>{};
  _Gesture? _gesture;
  Duration? _lastTap;

  void down(int finger, double x, double y, Duration time) {
    _fingers[finger] = (x, y);
    final gesture = _gesture;
    final caught = _scroll.gliding;
    if (caught) _scroll.stop();
    if (gesture == null) {
      final lastTap = _lastTap;
      _gesture = _Gesture(
        time,
        mayDrag: lastTap != null && time - lastTap < doubleTapTime,
        caught: caught,
      );
    } else {
      gesture.most = math.max(gesture.most, _fingers.length);
    }
  }

  void move(int finger, double x, double y, Duration time) {
    final last = _fingers[finger];
    final gesture = _gesture;
    if (last == null || gesture == null) return;
    final dx = x - last.$1, dy = y - last.$2;
    if (dx == 0 && dy == 0) return;
    _fingers[finger] = (x, y);
    gesture.travel += math.sqrt(dx * dx + dy * dy);

    if (_fingers.length >= 2) {
      gesture.heldX += dx;
      gesture.heldY += dy;
      if (gesture.travel <= tapSlop) return;
      gesture.scrolled = true;
      // Each finger reports separately, so each contributes its share.
      final scale = (reverseScroll ? 1 : -1) / pixelsPerNotch / _fingers.length;
      // Includes what was held back while it could still be a tap.
      _scroll.add(gesture.heldX * scale, gesture.heldY * scale, time);
      gesture.heldX = gesture.heldY = 0;
    } else if (gesture.most == 1) {
      if (gesture.mayDrag && !gesture.dragging && gesture.travel > tapSlop) {
        gesture.dragging = true;
        _sink.button(Button.BUTTON_LEFT, Action.ACTION_PRESS);
      }
      final gain = acceleration ? gesture.pointer.add(dx, dy, time) : 1.0;
      _sink.moveBy(dx * speed * gain, dy * speed * gain);
    }
    // A finger left over from a scroll does nothing, so the pointer stays put.
  }

  void up(int finger, Duration time) => _lift(finger, time);

  /// The system took the touch: release a drag, but never click.
  void cancel(int finger) => _lift(finger, null);

  /// Cancels every touch and any glide, for example when the pad is resized by
  /// a fold.
  void reset() {
    _scroll.stop();
    for (final finger in _fingers.keys.toList()) {
      cancel(finger);
    }
  }

  void _lift(int finger, Duration? time) {
    final gesture = _gesture;
    if (_fingers.remove(finger) == null || gesture == null) return;
    if (time == null) {
      gesture.cancelled = true;
      _scroll.stop();
    } else if (_fingers.length < 2) {
      _scroll.release(time);
    }
    if (_fingers.isNotEmpty) return;
    _gesture = null;

    if (gesture.dragging) {
      _sink.button(Button.BUTTON_LEFT, Action.ACTION_RELEASE);
    } else if (!gesture.scrolled &&
        !gesture.caught &&
        !gesture.cancelled &&
        time! - gesture.start < tapTime &&
        gesture.travel <= tapSlop * gesture.most) {
      final one = gesture.most == 1;
      _sink.button(
        one ? Button.BUTTON_LEFT : Button.BUTTON_RIGHT,
        Action.ACTION_CLICK,
      );
      if (one) _lastTap = time;
    }
  }
}

class _Gesture {
  _Gesture(this.start, {required this.mayDrag, required this.caught});

  final Duration start;

  /// It began right after a tap.
  final bool mayDrag;

  /// It stopped a gliding scroll, so it is not a tap.
  final bool caught;
  final pointer = PointerAcceleration();
  double travel = 0;

  /// Two-finger movement not yet scrolled.
  double heldX = 0, heldY = 0;
  int most = 1;
  bool dragging = false;
  bool scrolled = false;
  bool cancelled = false;
}
