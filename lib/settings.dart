import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'remote/server_address.dart';

/// Saved preferences. Typed text must never be added here; macros, which the
/// user writes to be saved, are in MacroStore.
class Settings extends ChangeNotifier {
  Settings(this._prefs);

  static const minSpeed = 0.5;
  static const maxSpeed = 4.0;

  final SharedPreferences _prefs;

  ServerAddress? get server {
    final saved = _prefs.getString('server');
    return saved == null ? null : ServerAddress.parse(saved);
  }

  set server(ServerAddress? value) {
    if (value != null) _prefs.setString('server', '$value');
    notifyListeners();
  }

  double get speed =>
      (_prefs.getDouble('speed') ?? 1.6).clamp(minSpeed, maxSpeed);
  set speed(double value) {
    _prefs.setDouble('speed', value);
    notifyListeners();
  }

  bool get acceleration => _prefs.getBool('acceleration') ?? false;
  set acceleration(bool value) {
    _prefs.setBool('acceleration', value);
    notifyListeners();
  }

  bool get reverseScroll => _prefs.getBool('reverseScroll') ?? false;
  set reverseScroll(bool value) {
    _prefs.setBool('reverseScroll', value);
    notifyListeners();
  }

  bool get useUdp => _prefs.getBool('useUdp') ?? true;
  set useUdp(bool value) {
    _prefs.setBool('useUdp', value);
    notifyListeners();
  }
}
