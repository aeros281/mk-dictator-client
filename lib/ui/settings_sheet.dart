import 'package:material_ui/material_ui.dart';

import '../l10n/app_localizations.dart';
import '../settings.dart';

class SettingsSheet extends StatelessWidget {
  const SettingsSheet({super.key, required this.settings});

  final Settings settings;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return SafeArea(
      child: ListenableBuilder(
        listenable: settings,
        builder: (context, _) => ListView(
          shrinkWrap: true,
          padding: const EdgeInsets.only(bottom: 16),
          children: [
            ListTile(
              title: Text(l10n.pointerSpeed),
              trailing: Text(
                l10n.speedValue(settings.speed.toStringAsFixed(1)),
              ),
            ),
            Slider(
              min: Settings.minSpeed,
              max: Settings.maxSpeed,
              divisions: 35,
              value: settings.speed,
              onChanged: (value) => settings.speed = value,
            ),
            SwitchListTile(
              title: Text(l10n.acceleration),
              subtitle: Text(l10n.accelerationHelp),
              value: settings.acceleration,
              onChanged: (value) => settings.acceleration = value,
            ),
            SwitchListTile(
              title: Text(l10n.reverseScroll),
              subtitle: Text(l10n.reverseScrollHelp),
              value: settings.reverseScroll,
              onChanged: (value) => settings.reverseScroll = value,
            ),
            SwitchListTile(
              title: Text(l10n.useUdp),
              subtitle: Text(l10n.useUdpHelp),
              value: settings.useUdp,
              onChanged: (value) => settings.useUdp = value,
            ),
          ],
        ),
      ),
    );
  }
}
