import 'package:material_ui/material_ui.dart';

import '../l10n/app_localizations.dart';
import '../remote/server_address.dart';
import 'scan_screen.dart';

class ConnectScreen extends StatefulWidget {
  const ConnectScreen({super.key, required this.onConnect, this.initial});

  final void Function(ServerAddress address) onConnect;
  final ServerAddress? initial;

  @override
  State<ConnectScreen> createState() => _ConnectScreenState();
}

class _ConnectScreenState extends State<ConnectScreen> {
  late final _address = TextEditingController(text: widget.initial?.toString());
  bool _invalid = false;

  @override
  void dispose() {
    _address.dispose();
    super.dispose();
  }

  void _submit() {
    final address = ServerAddress.parse(_address.text);
    setState(() => _invalid = address == null);
    if (address != null) widget.onConnect(address);
  }

  Future<void> _scan() async {
    final address = await Navigator.of(context).push<ServerAddress>(
      MaterialPageRoute(builder: (_) => const ScanScreen()),
    );
    if (address != null && mounted) widget.onConnect(address);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Scaffold(
      appBar: AppBar(title: Text(l10n.connectTitle)),
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 480),
            child: ListView(
              shrinkWrap: true,
              padding: const EdgeInsets.all(24),
              children: [
                Text(l10n.connectHelp),
                const SizedBox(height: 24),
                FilledButton.icon(
                  onPressed: _scan,
                  icon: const Icon(Icons.qr_code_scanner),
                  label: Text(l10n.scanQr),
                ),
                const SizedBox(height: 32),
                TextField(
                  controller: _address,
                  keyboardType: TextInputType.url,
                  autocorrect: false,
                  textInputAction: TextInputAction.go,
                  onSubmitted: (_) => _submit(),
                  decoration: InputDecoration(
                    border: const OutlineInputBorder(),
                    labelText: l10n.address,
                    hintText: l10n.addressHint,
                    errorText: _invalid ? l10n.addressInvalid : null,
                  ),
                ),
                const SizedBox(height: 12),
                OutlinedButton(onPressed: _submit, child: Text(l10n.connect)),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
