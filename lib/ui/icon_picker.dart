import 'package:material_ui/material_ui.dart';

import '../l10n/app_localizations.dart';
import '../macros/brand_catalog.dart';
import '../macros/macro.dart';
import 'macro_icon_view.dart';

/// Pops with a record holding the chosen icon, where null means the first
/// letter, or with nothing when cancelled.
class IconPicker extends StatefulWidget {
  const IconPicker({super.key, required this.macroName});

  final String macroName;

  @override
  State<IconPicker> createState() => _IconPickerState();
}

class _IconPickerState extends State<IconPicker> {
  BrandCatalog? _catalog;
  String _query = '';
  List<BrandIcon> _brands = const [];

  @override
  void initState() {
    super.initState();
    BrandCatalog.load().then((catalog) {
      if (!mounted) return;
      _catalog = catalog;
      _search(_query);
    });
  }

  void _search(String query) => setState(() {
    _query = query;
    _brands = _catalog?.search(query) ?? const [];
  });

  void _pick(MacroIcon? icon) => Navigator.of(context).pop((icon: icon));

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final text = Theme.of(context).textTheme;
    final wanted = BrandCatalog.simplify(_query);
    final symbols = [
      for (final name in macroSymbols.keys)
        if (name.contains(wanted)) name,
    ];

    Widget header(String label) => SliverPadding(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 4),
      sliver: SliverToBoxAdapter(child: Text(label, style: text.titleSmall)),
    );
    Widget grid(int count, Widget Function(int index) build) => SliverPadding(
      padding: const EdgeInsets.symmetric(horizontal: 12),
      sliver: SliverGrid.builder(
        gridDelegate: SliverGridDelegateWithMaxCrossAxisExtent(
          maxCrossAxisExtent: 96,
          mainAxisExtent: 60 + MediaQuery.textScalerOf(context).scale(16),
        ),
        itemCount: count,
        itemBuilder: (context, index) => build(index),
      ),
    );

    return Scaffold(
      appBar: AppBar(title: Text(l10n.macroIcon)),
      body: SafeArea(
        top: false,
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              child: TextField(
                onChanged: _search,
                autocorrect: false,
                textInputAction: TextInputAction.search,
                decoration: InputDecoration(
                  border: const OutlineInputBorder(),
                  prefixIcon: const Icon(Icons.search),
                  hintText: l10n.iconSearch,
                ),
              ),
            ),
            Expanded(
              child: CustomScrollView(
                keyboardDismissBehavior:
                    ScrollViewKeyboardDismissBehavior.onDrag,
                slivers: [
                  if (_query.isEmpty)
                    grid(
                      1,
                      (_) => _Choice(
                        icon: null,
                        macroName: widget.macroName,
                        label: l10n.iconLetter,
                        onTap: () => _pick(null),
                      ),
                    ),
                  // Before the 3,000 or so brands, where they would be lost.
                  if (symbols.isNotEmpty) ...[
                    header(l10n.iconGeneral),
                    grid(symbols.length, (index) {
                      final icon = SymbolIcon(symbols[index]);
                      return _Choice(
                        icon: icon,
                        label: icon.name,
                        onTap: () => _pick(icon),
                      );
                    }),
                  ],
                  if (_brands.isNotEmpty) ...[
                    header(l10n.iconBrands),
                    grid(_brands.length, (index) {
                      final icon = _brands[index];
                      return _Choice(
                        icon: icon,
                        label: icon.title,
                        onTap: () => _pick(icon),
                      );
                    }),
                  ],
                  if (_catalog == null)
                    const SliverPadding(
                      padding: EdgeInsets.all(24),
                      sliver: SliverToBoxAdapter(
                        child: Center(child: CircularProgressIndicator()),
                      ),
                    )
                  else if (symbols.isEmpty && _brands.isEmpty)
                    header(l10n.iconNone),
                  SliverPadding(
                    padding: const EdgeInsets.all(16),
                    sliver: SliverToBoxAdapter(
                      child: Text(l10n.iconCredits, style: text.bodySmall),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _Choice extends StatelessWidget {
  const _Choice({
    required this.icon,
    required this.label,
    required this.onTap,
    this.macroName = '',
  });

  final MacroIcon? icon;
  final String label;
  final String macroName;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) => InkWell(
    onTap: onTap,
    borderRadius: BorderRadius.circular(12),
    child: Padding(
      padding: const EdgeInsets.all(6),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        spacing: 6,
        children: [
          MacroIconView(icon: icon, name: macroName, size: 32),
          Text(
            label,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: Theme.of(context).textTheme.labelSmall,
          ),
        ],
      ),
    ),
  );
}
