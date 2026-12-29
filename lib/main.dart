import 'package:flutter/widgets.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:wakelock_plus/wakelock_plus.dart';

import 'app.dart';
import 'remote/remote_client.dart';
import 'settings.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final settings = Settings(await SharedPreferences.getInstance());
  runApp(
    App(
      settings: settings,
      client: RemoteClient(useUdp: settings.useUdp),
      keepScreenOn: (on) => WakelockPlus.toggle(enable: on),
    ),
  );
}
