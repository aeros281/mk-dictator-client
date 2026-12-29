import 'dart:async';
import 'dart:math' as math;

import 'input_sink.dart';

/// Smooths one scroll at a time: joins the movement of all fingers, drops
/// sideways jitter, speeds up fast movement, and glides to a stop after a flick.
///
/// Distances are in wheel notches, before acceleration.
class ScrollMotion {
  ScrollMotion(this._sink);

  /// About one screen frame. Faster would flood slow applications.
  static const tick = Duration(milliseconds: 16);

  /// How long a glide takes to slow down to about a third of its speed.
  static const glideTime = Duration(milliseconds: 500);

  /// Movement considered when measuring the speed of a flick.
  static const _window = Duration(milliseconds: 100);

  /// Fingers that rested this long before lifting did not flick.
  static const _rest = Duration(milliseconds: 50);

  // Notches per second.
  static const _slowestFlick = 4.0;
  static const _fastestFlick = 200.0;
  static const _slowestGlide = 0.5;

  // Finger speeds between which acceleration grows from 1 to its maximum.
  static const _accelerateFrom = 6.0;
  static const _accelerateTo = 48.0;
  static const _maxAcceleration = 2.0;

  final InputSink _sink;
  final _recent = <(Duration, double, double)>[];
  bool _active = false;
  bool _flushQueued = false;
  double _pendingX = 0, _pendingY = 0;
  double _travelX = 0, _travelY = 0;
  Timer? _glide;

  bool get gliding => _glide != null;

  void add(double dx, double dy, Duration time) {
    if (gliding) stop();
    _active = true;
    _travelX += dx.abs();
    _travelY += dy.abs();
    // An axis counts only once it has a fair share of the whole scroll.
    final x = _travelX * 2 > _travelY ? dx : 0.0;
    final y = _travelY * 2 > _travelX ? dy : 0.0;
    _recent
      ..add((time, x, y))
      ..removeWhere((s) => time - s.$1 > _window);
    final (vx, vy) = _speed();
    final gain = _acceleration(math.sqrt(vx * vx + vy * vy));
    _pendingX += x * gain;
    _pendingY += y * gain;
    // All touches of one frame are delivered in one go, before microtasks run,
    // so this joins them without delaying anything.
    if (_flushQueued) return;
    _flushQueued = true;
    scheduleMicrotask(() {
      _flushQueued = false;
      _flush();
    });
  }

  /// The fingers lifted: glide on if they were moving, otherwise finish.
  void release(Duration time) {
    if (!_active || gliding) return;
    _flush();
    if (time - _recent.last.$1 > _rest) return stop();
    final (vx, vy) = _speed();
    final fingers = math.sqrt(vx * vx + vy * vy);
    if (fingers < _slowestFlick) return stop();
    // Starts at the speed the content had under the fingers.
    final speed = math.min(fingers * _acceleration(fingers), _fastestFlick);
    final scale = speed / fingers;

    final seconds = glideTime.inMicroseconds / Duration.microsecondsPerSecond;
    var left = 1.0;
    _glide = Timer.periodic(tick, (timer) {
      // `timer.tick` also counts missed ticks, so a late timer catches up.
      final elapsed = tick * timer.tick;
      final now = math.exp(-elapsed.inMicroseconds / glideTime.inMicroseconds);
      final step = (left - now) * seconds * scale;
      left = now;
      _sink.scroll(vx * step, vy * step);
      if (speed * now < _slowestGlide) stop();
    });
  }

  /// Ends the scroll at once, without a glide.
  void stop() {
    _glide?.cancel();
    _glide = null;
    if (!_active) return;
    _flush();
    _active = false;
    _recent.clear();
    _travelX = _travelY = 0;
    _sink.scroll(0, 0, finish: true);
  }

  void _flush() {
    if (_pendingX == 0 && _pendingY == 0) return;
    final x = _pendingX, y = _pendingY;
    _pendingX = _pendingY = 0;
    _sink.scroll(x, y);
  }

  static double _acceleration(double speed) {
    final t = (speed - _accelerateFrom) / (_accelerateTo - _accelerateFrom);
    return 1 + (_maxAcceleration - 1) * t.clamp(0.0, 1.0);
  }

  /// Recent finger speed in notches per second.
  (double, double) _speed() {
    final first = _recent.first.$1;
    final span =
        (_recent.last.$1 - first).inMicroseconds /
        Duration.microsecondsPerSecond;
    if (span <= 0) return (0, 0);
    var x = 0.0, y = 0.0;
    for (final (at, dx, dy) in _recent) {
      // The first movement happened before the measured span.
      if (at == first) continue;
      x += dx;
      y += dy;
    }
    return (x / span, y / span);
  }
}
