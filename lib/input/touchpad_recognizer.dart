import 'dart:math' as math;

import 'input_sink.dart';

/// Turns raw touches into pointer motion, clicks, drags and scrolling.
///
/// The behaviour and values follow the server's web client.
class TouchpadRecognizer {
  TouchpadRecognizer(this._sink);

  static const tapTime = Duration(milliseconds: 220);
  static const tapSlop = 8.0;
  static const doubleTapTime = Duration(milliseconds: 250);
  static const pixelsPerNotch = 40.0;

  final InputSink _sink;
  double speed = 1.6;
  bool reverseScroll = false;

  final _fingers = <int, (double, double)>{};
  _Gesture? _gesture;
  Duration? _lastTap;

  void down(int finger, double x, double y, Duration time) {
    _fingers[finger] = (x, y);
    final gesture = _gesture;
    if (gesture == null) {
      final lastTap = _lastTap;
      _gesture = _Gesture(
        time,
        mayDrag: lastTap != null && time - lastTap < doubleTapTime,
      );
    } else {
      gesture.most = math.max(gesture.most, _fingers.length);
    }
  }

  void move(int finger, double x, double y) {
    final last = _fingers[finger];
    final gesture = _gesture;
    if (last == null || gesture == null) return;
    final dx = x - last.$1, dy = y - last.$2;
    if (dx == 0 && dy == 0) return;
    _fingers[finger] = (x, y);
    gesture.travel += math.sqrt(dx * dx + dy * dy);

    if (_fingers.length >= 2) {
      if (gesture.travel <= tapSlop) return;
      gesture.scrolled = true;
      // Each finger reports separately, so each contributes its share.
      final scale = (reverseScroll ? 1 : -1) / pixelsPerNotch / _fingers.length;
      _sink.scroll(dx * scale, dy * scale);
    } else if (gesture.most == 1) {
      if (gesture.mayDrag && !gesture.dragging && gesture.travel > tapSlop) {
        gesture.dragging = true;
        _sink.button(Button.BUTTON_LEFT, Action.ACTION_PRESS);
      }
      _sink.moveBy(dx * speed, dy * speed);
    }
    // A finger left over from a scroll does nothing, so the pointer stays put.
  }

  void up(int finger, Duration time) => _lift(finger, time);

  /// The system took the touch: release a drag, but never click.
  void cancel(int finger) => _lift(finger, null);

  /// Cancels every touch, for example when the pad is resized by a fold.
  void reset() {
    for (final finger in _fingers.keys.toList()) {
      cancel(finger);
    }
  }

  void _lift(int finger, Duration? time) {
    final gesture = _gesture;
    if (_fingers.remove(finger) == null || gesture == null) return;
    if (time == null) gesture.cancelled = true;
    if (_fingers.isNotEmpty) return;
    _gesture = null;

    if (gesture.scrolled) _sink.scroll(0, 0, finish: true);
    if (gesture.dragging) {
      _sink.button(Button.BUTTON_LEFT, Action.ACTION_RELEASE);
    } else if (!gesture.scrolled &&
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
  _Gesture(this.start, {required this.mayDrag});

  final Duration start;

  /// It began right after a tap.
  final bool mayDrag;
  double travel = 0;
  int most = 1;
  bool dragging = false;
  bool scrolled = false;
  bool cancelled = false;
}
