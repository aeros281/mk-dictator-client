import 'dart:math' as math;

/// Makes fast pointer movement go further, so one swipe can cross the screen
/// while slow movement stays precise. Measures one touch at a time.
///
/// The gain applies to the movement being reported, so nothing is delayed.
class PointerAcceleration {
  /// Movement considered when measuring the finger's speed. Short, so the gain
  /// drops as soon as the finger slows down near its target.
  static const _window = Duration(milliseconds: 50);

  /// Shortest time to measure over: touches reported almost together would
  /// otherwise look very fast.
  static const _minSpan = Duration(milliseconds: 8);

  // Finger speeds, in pixels per second, between which the gain grows from 1 to
  // its maximum.
  static const _from = 150.0;
  static const _to = 1200.0;
  static const _maxGain = 2.5;

  final _recent = <(Duration, double, double)>[];

  /// Records a movement and returns how much to multiply it by.
  double add(double dx, double dy, Duration time) {
    _recent
      ..add((time, dx, dy))
      ..removeWhere((s) => time - s.$1 > _window);
    final first = _recent.first.$1;
    if (time <= first) return 1;
    var x = 0.0, y = 0.0;
    for (final (at, dx, dy) in _recent) {
      // The first movement happened before the measured span.
      if (at == first) continue;
      x += dx;
      y += dy;
    }
    final span = math.max(
      (time - first).inMicroseconds,
      _minSpan.inMicroseconds,
    );
    final speed =
        math.sqrt(x * x + y * y) * Duration.microsecondsPerSecond / span;
    final t = (speed - _from) / (_to - _from);
    return 1 + (_maxGain - 1) * t.clamp(0.0, 1.0);
  }
}
