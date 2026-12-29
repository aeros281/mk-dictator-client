import 'package:material_ui/material_ui.dart';

import '../l10n/app_localizations.dart';
import '../macros/macro.dart';
import '../macros/macro_runner.dart';
import '../macros/macro_store.dart';
import 'macro_editor.dart';
import 'macro_icon_view.dart';

class MacrosPanel extends StatelessWidget {
  const MacrosPanel({
    super.key,
    required this.store,
    required this.runner,
    required this.platform,
  });

  final MacroStore store;
  final MacroRunner runner;

  /// "windows" or "linux", for the name of the Win/Super key.
  final String Function() platform;

  Future<void> _run(BuildContext context, Macro macro) async {
    final finished = await runner.run(macro);
    if (finished || !context.mounted) return;
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(content: Text(AppLocalizations.of(context).macroNotSent)),
      );
  }

  /// Adds a macro, or edits the one at [index].
  void _edit(BuildContext context, [int? index]) => Navigator.of(context).push(
    MaterialPageRoute<void>(
      builder: (_) => MacroEditor(
        initial: index == null ? null : store.macros[index],
        platform: platform(),
        onSave: (macro) =>
            index == null ? store.add(macro) : store.replace(index, macro),
        onDelete: index == null ? null : () => store.removeAt(index),
      ),
    ),
  );

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return ListenableBuilder(
      listenable: Listenable.merge([store, runner]),
      builder: (context, _) {
        final macros = store.macros;
        if (macros.isEmpty) {
          return Center(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(24),
              child: Column(
                spacing: 16,
                children: [
                  Text(l10n.macrosHelp, textAlign: TextAlign.center),
                  FilledButton.icon(
                    onPressed: () => _edit(context),
                    icon: const Icon(Icons.add),
                    label: Text(l10n.newMacro),
                  ),
                ],
              ),
            ),
          );
        }
        return GridView.builder(
          padding: const EdgeInsets.all(12),
          gridDelegate: SliverGridDelegateWithMaxCrossAxisExtent(
            maxCrossAxisExtent: 140,
            mainAxisExtent: 84 + MediaQuery.textScalerOf(context).scale(40),
            mainAxisSpacing: 8,
            crossAxisSpacing: 8,
          ),
          itemCount: macros.length + 1,
          itemBuilder: (context, index) {
            if (index == macros.length) {
              return _Tile(
                icon: const Icon(Icons.add, size: 36),
                label: l10n.newMacro,
                outlined: true,
                onTap: () => _edit(context),
              );
            }
            final macro = macros[index];
            return _Tile(
              icon: MacroIconView(icon: macro.icon, name: macro.name),
              label: macro.name,
              active: identical(runner.running, macro),
              onTap: () => _run(context, macro),
              editLabel: l10n.editNamed(macro.name),
              onEdit: () => _edit(context, index),
            );
          },
        );
      },
    );
  }
}

class _Tile extends StatelessWidget {
  const _Tile({
    required this.icon,
    required this.label,
    required this.onTap,
    this.active = false,
    this.outlined = false,
    this.editLabel,
    this.onEdit,
  });

  final Widget icon;
  final String label;
  final VoidCallback onTap;
  final bool active;
  final bool outlined;
  final String? editLabel;
  final VoidCallback? onEdit;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return Material(
      color: active
          ? colors.primaryContainer
          : outlined
          ? Colors.transparent
          : colors.surfaceContainerHigh,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        side: outlined
            ? BorderSide(color: colors.outlineVariant)
            : BorderSide.none,
      ),
      clipBehavior: Clip.antiAlias,
      child: Stack(
        fit: StackFit.expand,
        children: [
          InkWell(
            onTap: onTap,
            onLongPress: onEdit,
            child: Padding(
              padding: const EdgeInsets.fromLTRB(8, 24, 8, 8),
              child: Column(
                spacing: 8,
                children: [
                  icon,
                  Expanded(
                    child: Text(
                      label,
                      textAlign: TextAlign.center,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: Theme.of(context).textTheme.labelLarge,
                    ),
                  ),
                ],
              ),
            ),
          ),
          if (onEdit != null)
            Positioned(
              top: 0,
              right: 0,
              child: IconButton(
                onPressed: onEdit,
                tooltip: editLabel,
                iconSize: 18,
                constraints: const BoxConstraints.tightFor(
                  width: 40,
                  height: 40,
                ),
                padding: EdgeInsets.zero,
                color: colors.onSurfaceVariant,
                icon: const Icon(Icons.edit_outlined),
              ),
            ),
        ],
      ),
    );
  }
}
