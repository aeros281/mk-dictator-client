import 'package:material_ui/material_ui.dart';

import 'input/keyboard_controller.dart';
import 'input/touchpad_recognizer.dart';
import 'l10n/app_localizations.dart';
import 'macros/macro_runner.dart';
import 'macros/macro_store.dart';
import 'remote/remote_client.dart';
import 'remote/server_address.dart';
import 'settings.dart';
import 'ui/connect_screen.dart';
import 'ui/home_screen.dart';

/// Owns everything that must outlive a layout change, such as a fold.
class App extends StatefulWidget {
  const App({
    super.key,
    required this.settings,
    required this.macros,
    required this.client,
    required this.keepScreenOn,
  });

  final Settings settings;
  final MacroStore macros;
  final RemoteClient client;
  final void Function(bool on) keepScreenOn;

  @override
  State<App> createState() => _AppState();
}

class _AppState extends State<App> {
  late final _keyboard = KeyboardController(widget.client);
  late final _touchpad = TouchpadRecognizer(widget.client);
  late final _macroRunner = MacroRunner(
    widget.client,
    // The computer's text no longer matches the live field.
    onStart: _keyboard.resetLive,
  );
  late final AppLifecycleListener _lifecycle;
  final _navigator = GlobalKey<NavigatorState>();
  bool _screenOn = false;

  @override
  void initState() {
    super.initState();
    _lifecycle = AppLifecycleListener(
      onInactive: () {
        _touchpad.reset();
        _macroRunner.stop();
        widget.client.releaseAll();
      },
      onHide: widget.client.suspend,
      onResume: widget.client.resume,
    );
    widget.settings.addListener(_applySettings);
    widget.client.addListener(_onClientChanged);
    _applySettings();
    final server = widget.settings.server;
    if (server != null) widget.client.connect(server);
  }

  @override
  void dispose() {
    _lifecycle.dispose();
    widget.settings.removeListener(_applySettings);
    widget.client.removeListener(_onClientChanged);
    _touchpad.reset();
    _macroRunner.dispose();
    _keyboard.dispose();
    super.dispose();
  }

  void _applySettings() {
    _touchpad
      ..speed = widget.settings.speed
      ..acceleration = widget.settings.acceleration
      ..reverseScroll = widget.settings.reverseScroll;
    widget.client.useUdp = widget.settings.useUdp;
  }

  void _onClientChanged() {
    final connected = widget.client.connected;
    if (!connected) {
      _touchpad.reset();
      // The rest must not reach a later session or another computer.
      _macroRunner.stop();
    }
    if (connected == _screenOn) return;
    _screenOn = connected;
    widget.keepScreenOn(connected);
  }

  void _connect(ServerAddress address) {
    // Text typed for one computer must not reach another.
    if (address != widget.client.address) _keyboard.resetLive();
    widget.client.connect(address);
    widget.settings.server = address;
    _navigator.currentState!.popUntil((route) => route.isFirst);
  }

  @override
  Widget build(BuildContext context) {
    ThemeData theme(Brightness brightness) => ThemeData(
      colorScheme: ColorScheme.fromSeed(
        seedColor: Colors.indigo,
        brightness: brightness,
      ),
    );
    return MaterialApp(
      navigatorKey: _navigator,
      onGenerateTitle: (context) => AppLocalizations.of(context).appTitle,
      theme: theme(Brightness.light),
      darkTheme: theme(Brightness.dark),
      localizationsDelegates: const [
        AppLocalizations.delegate,
        ...GlobalMaterialLocalizations.delegates,
      ],
      supportedLocales: AppLocalizations.supportedLocales,
      home: ListenableBuilder(
        listenable: widget.settings,
        builder: (context, _) => widget.settings.server == null
            ? ConnectScreen(onConnect: _connect)
            : HomeScreen(
                client: widget.client,
                settings: widget.settings,
                keyboard: _keyboard,
                touchpad: _touchpad,
                macros: widget.macros,
                macroRunner: _macroRunner,
                onConnect: _connect,
              ),
      ),
    );
  }
}
