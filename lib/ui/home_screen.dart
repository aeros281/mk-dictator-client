import 'dart:async';

import 'package:material_ui/material_ui.dart';

import '../input/keyboard_controller.dart';
import '../input/touchpad_recognizer.dart';
import '../l10n/app_localizations.dart';
import '../macros/macro_runner.dart';
import '../macros/macro_store.dart';
import '../remote/remote_client.dart';
import '../remote/server_address.dart';
import '../settings.dart';
import 'connect_screen.dart';
import 'control_layout.dart';
import 'keyboard_panel.dart';
import 'macros_panel.dart';
import 'settings_sheet.dart';
import 'touchpad_panel.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({
    super.key,
    required this.client,
    required this.settings,
    required this.keyboard,
    required this.touchpad,
    required this.macros,
    required this.macroRunner,
    required this.onConnect,
  });

  final RemoteClient client;
  final Settings settings;
  final KeyboardController keyboard;
  final TouchpadRecognizer touchpad;
  final MacroStore macros;
  final MacroRunner macroRunner;
  final void Function(ServerAddress address) onConnect;

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  static const _barHeight = 48.0;

  late final StreamSubscription<String> _errors;

  @override
  void initState() {
    super.initState();
    _errors = widget.client.errors.listen((message) {
      if (!mounted) return;
      ScaffoldMessenger.of(context)
        ..hideCurrentSnackBar()
        ..showSnackBar(
          SnackBar(
            content: Text(AppLocalizations.of(context).serverError(message)),
          ),
        );
    });
  }

  @override
  void dispose() {
    _errors.cancel();
    super.dispose();
  }

  void _changeComputer() => Navigator.of(context).push(
    MaterialPageRoute<void>(
      builder: (_) => ConnectScreen(
        onConnect: widget.onConnect,
        initial: widget.settings.server,
      ),
    ),
  );

  void _openSettings() => showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    showDragHandle: true,
    builder: (_) => SettingsSheet(settings: widget.settings),
  );

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final size = MediaQuery.sizeOf(context);
    final body = Rect.fromLTRB(
      0,
      MediaQuery.paddingOf(context).top + _barHeight,
      size.width,
      size.height,
    );
    final arrangement = ControlArrangement.choose(
      body,
      MediaQuery.displayFeaturesOf(context),
    );
    return Scaffold(
      // Half-folded, the phone keyboard covers the touchpad half only. Moving
      // the panes would push them across the fold.
      resizeToAvoidBottomInset: arrangement is! Stacked,
      appBar: AppBar(
        toolbarHeight: _barHeight,
        title: _Status(widget.client),
        actions: [
          IconButton(
            onPressed: _changeComputer,
            tooltip: l10n.changeComputer,
            icon: const Icon(Icons.computer),
          ),
          IconButton(
            onPressed: _openSettings,
            tooltip: l10n.settings,
            icon: const Icon(Icons.settings),
          ),
        ],
      ),
      body: ControlLayout(
        arrangement: arrangement,
        touchpadLabel: l10n.touchpad,
        keyboardLabel: l10n.keyboard,
        macrosLabel: l10n.macros,
        touchpad: TouchpadPanel(sink: widget.client, touchpad: widget.touchpad),
        keyboard: ListenableBuilder(
          listenable: widget.client,
          builder: (context, _) => KeyboardPanel(
            keyboard: widget.keyboard,
            platform: widget.client.platform,
          ),
        ),
        macros: MacrosPanel(
          store: widget.macros,
          runner: widget.macroRunner,
          platform: () => widget.client.platform,
        ),
      ),
    );
  }
}

class _Status extends StatelessWidget {
  const _Status(this.client);

  final RemoteClient client;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final colors = Theme.of(context).colorScheme;
    final style = Theme.of(context).textTheme.titleSmall;
    return ListenableBuilder(
      listenable: Listenable.merge([client, client.latency]),
      builder: (context, _) {
        final latency = client.latency.value;
        final text = switch (client.state) {
          LinkState.connected when !client.versionMatches =>
            l10n.versionMismatch,
          LinkState.connected => [
            l10n.connected,
            if (latency != null) l10n.latency(latency.inMilliseconds),
          ].join(' · '),
          LinkState.connecting => l10n.connecting,
          LinkState.idle || LinkState.waiting => l10n.waiting,
        };
        return Row(
          children: [
            Icon(
              client.connected ? Icons.link : Icons.link_off,
              size: 20,
              color: client.connected ? colors.primary : colors.error,
            ),
            const SizedBox(width: 8),
            Expanded(
              child: Text(
                text,
                style: style,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ],
        );
      },
    );
  }
}
