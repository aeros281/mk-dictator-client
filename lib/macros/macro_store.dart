import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'macro.dart';

/// The saved macros.
///
/// Their text is the only text the app stores: the user asked for it to be
/// saved, and the editor warns against passwords.
class MacroStore extends ChangeNotifier {
  MacroStore(this._prefs) {
    final saved = _prefs.getString(_key);
    if (saved == null) return;
    try {
      _macros = [
        for (final macro in jsonDecode(saved) as List)
          Macro.fromJson(macro as Map<String, Object?>),
      ];
    } on Object {
      // Unreadable data must not stop the app from starting.
    }
  }

  static const _key = 'macros';

  final SharedPreferences _prefs;
  List<Macro> _macros = const [];

  List<Macro> get macros => _macros;

  void add(Macro macro) => _save([..._macros, macro]);

  void replace(int index, Macro macro) => _save([..._macros]..[index] = macro);

  void removeAt(int index) => _save([..._macros]..removeAt(index));

  void _save(List<Macro> macros) {
    _macros = List.unmodifiable(macros);
    _prefs.setString(
      _key,
      jsonEncode([for (final macro in _macros) macro.toJson()]),
    );
    notifyListeners();
  }
}
