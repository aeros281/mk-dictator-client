import 'package:flutter/widgets.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:wakelock_plus/wakelock_plus.dart';

import 'app.dart';
import 'macros/macro_store.dart';
import 'remote/remote_client.dart';
import 'settings.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final prefs = await SharedPreferences.getInstance();
  final settings = Settings(prefs);
  runApp(
    App(
      settings: settings,
      macros: MacroStore(prefs),
      client: RemoteClient(useUdp: settings.useUdp),
      keepScreenOn: (on) => WakelockPlus.toggle(enable: on),
    ),
  );
}
