import 'dart:convert';

import 'package:material_ui/material_ui.dart';

import '../input/keys.dart';
import '../l10n/app_localizations.dart';
import '../macros/macro.dart';
import 'icon_picker.dart';
import 'key_names.dart';
import 'macro_icon_view.dart';

class MacroEditor extends StatefulWidget {
  const MacroEditor({
    super.key,
    this.initial,
    required this.platform,
    required this.onSave,
    this.onDelete,
  });

  /// Null for a new macro.
  final Macro? initial;

  /// "windows" or "linux", for the name of the Win/Super key.
  final String platform;
  final void Function(Macro macro) onSave;
  final VoidCallback? onDelete;

  @override
  State<MacroEditor> createState() => _MacroEditorState();
}

class _MacroEditorState extends State<MacroEditor> {
  late final _name = TextEditingController(text: widget.initial?.name);
  late MacroIcon? _icon = widget.initial?.icon;
  late final List<_Draft> _steps = [
    for (final step in widget.initial?.steps ?? const [PressStep()])
      _Draft(step),
  ];

  /// Removed steps, whose text fields may still be on screen for a frame.
  final _removed = <_Draft>[];
  late final String _before = _snapshot();

  /// Mistakes are only pointed out once the user tried to save.
  bool _showErrors = false;

  @override
  void initState() {
    super.initState();
    _before; // Taken before the first change.
  }

  @override
  void dispose() {
    _name.dispose();
    for (final step in _steps.followedBy(_removed)) {
      step.text.dispose();
    }
    super.dispose();
  }

  Macro _build() => Macro(
    name: _name.text.trim(),
    icon: _icon,
    steps: [for (final step in _steps) step.build()],
  );

  String _snapshot() => jsonEncode(_build().toJson());

  void _save() {
    final macro = _build();
    if (macro.name.isEmpty ||
        _steps.isEmpty ||
        _steps.any((step) => step.problem != null)) {
      setState(() => _showErrors = true);
      return;
    }
    widget.onSave(macro);
    Navigator.of(context).pop();
  }

  Future<bool> _confirm(String question, String action) async {
    final l10n = AppLocalizations.of(context);
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(question),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(false),
            child: Text(l10n.cancel),
          ),
          TextButton(
            onPressed: () => Navigator.of(context).pop(true),
            child: Text(action),
          ),
        ],
      ),
    );
    return (confirmed ?? false) && mounted;
  }

  Future<void> _delete() async {
    final l10n = AppLocalizations.of(context);
    if (!await _confirm(l10n.macroDeleteQuestion, l10n.delete)) return;
    widget.onDelete!();
    if (mounted) Navigator.of(context).pop();
  }

  Future<void> _leave() async {
    final l10n = AppLocalizations.of(context);
    if (_snapshot() != _before &&
        !await _confirm(l10n.macroDiscardQuestion, l10n.discard)) {
      return;
    }
    if (mounted) Navigator.of(context).pop();
  }

  Future<void> _pickIcon() async {
    final picked = await Navigator.of(context).push(
      MaterialPageRoute<({MacroIcon? icon})>(
        builder: (_) => IconPicker(macroName: _name.text),
      ),
    );
    if (picked != null && mounted) setState(() => _icon = picked.icon);
  }

  void _add(MacroStep step) => setState(() => _steps.add(_Draft(step)));

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, _) {
        if (!didPop) _leave();
      },
      child: Scaffold(
        appBar: AppBar(
          title: Text(widget.initial == null ? l10n.newMacro : l10n.editMacro),
          actions: [
            if (widget.onDelete != null)
              IconButton(
                onPressed: _delete,
                tooltip: l10n.delete,
                icon: const Icon(Icons.delete_outline),
              ),
            TextButton(onPressed: _save, child: Text(l10n.save)),
            const SizedBox(width: 8),
          ],
        ),
        body: SafeArea(
          top: false,
          child: ReorderableListView.builder(
            padding: const EdgeInsets.all(16),
            buildDefaultDragHandles: false,
            header: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  spacing: 12,
                  children: [
                    IconButton.filledTonal(
                      onPressed: _pickIcon,
                      tooltip: l10n.macroIcon,
                      style: IconButton.styleFrom(
                        fixedSize: const Size.square(56),
                        backgroundColor: theme.colorScheme.surfaceContainerHigh,
                      ),
                      icon: ListenableBuilder(
                        listenable: _name,
                        builder: (context, _) => MacroIconView(
                          icon: _icon,
                          name: _name.text.isEmpty ? '?' : _name.text,
                          size: 32,
                        ),
                      ),
                    ),
                    Expanded(
                      child: TextField(
                        controller: _name,
                        onChanged: (_) {
                          if (_showErrors) setState(() {});
                        },
                        textCapitalization: TextCapitalization.sentences,
                        decoration: InputDecoration(
                          border: const OutlineInputBorder(),
                          labelText: l10n.macroName,
                          errorText: _showErrors && _name.text.trim().isEmpty
                              ? l10n.macroNameMissing
                              : null,
                        ),
                      ),
                    ),
                  ],
                ),
                Padding(
                  padding: const EdgeInsets.only(top: 20, bottom: 4),
                  child: Text(
                    l10n.macroSteps,
                    style: theme.textTheme.titleMedium,
                  ),
                ),
                if (_showErrors && _steps.isEmpty)
                  Text(
                    l10n.macroStepsMissing,
                    style: TextStyle(color: theme.colorScheme.error),
                  ),
              ],
            ),
            itemCount: _steps.length,
            onReorderItem: (from, to) =>
                setState(() => _steps.insert(to, _steps.removeAt(from))),
            itemBuilder: (context, index) {
              final step = _steps[index];
              return _StepCard(
                key: ObjectKey(step),
                step: step,
                index: index,
                platform: widget.platform,
                showErrors: _showErrors,
                onChanged: () => setState(() {}),
                onRemove: () => setState(() {
                  _removed.add(_steps.removeAt(index));
                }),
              );
            },
            footer: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              spacing: 16,
              children: [
                Padding(
                  padding: const EdgeInsets.only(top: 8),
                  child: Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: [
                      OutlinedButton.icon(
                        onPressed: () => _add(const PressStep()),
                        icon: const Icon(Icons.add),
                        label: Text(l10n.stepPress),
                      ),
                      OutlinedButton.icon(
                        onPressed: () => _add(const TextStep('')),
                        icon: const Icon(Icons.add),
                        label: Text(l10n.stepText),
                      ),
                    ],
                  ),
                ),
                Text(l10n.macroPrivacy, style: theme.textTheme.bodySmall),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

enum _Problem { noText, noCharacter, noKey }

/// A step while it is being edited, when it may still be incomplete.
class _Draft {
  _Draft(MacroStep step)
    : isText = step is TextStep,
      text = TextEditingController(
        text: switch (step) {
          TextStep(:final text) => text,
          PressStep(:final character) => character,
        },
      ),
      usage = step is PressStep ? step.usage : null,
      modifiers = step is PressStep ? step.modifiers.toSet() : {};

  final bool isText;

  /// The whole text, or the one character to press.
  final TextEditingController text;

  /// Null to press the character.
  int? usage;
  final Set<int> modifiers;

  MacroStep build() => isText
      ? TextStep(text.text)
      : PressStep(
          character: text.text,
          usage: usage,
          modifiers: Keys.modifiers.where(modifiers.contains).toList(),
        );

  _Problem? get problem => switch (build()) {
    TextStep(:final text) => text.isEmpty ? _Problem.noText : null,
    PressStep(usage: null, character: '') => _Problem.noCharacter,
    PressStep(isPlainCharacter: false, key: null) => _Problem.noKey,
    PressStep() => null,
  };
}

class _StepCard extends StatelessWidget {
  const _StepCard({
    super.key,
    required this.step,
    required this.index,
    required this.platform,
    required this.showErrors,
    required this.onChanged,
    required this.onRemove,
  });

  final _Draft step;
  final int index;
  final String platform;
  final bool showErrors;
  final VoidCallback onChanged;
  final VoidCallback onRemove;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Card(
      margin: const EdgeInsets.symmetric(vertical: 6),
      child: Padding(
        padding: const EdgeInsets.fromLTRB(12, 4, 4, 12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(
                    '${index + 1}. ${step.isText ? l10n.stepText : l10n.stepPress}',
                    style: Theme.of(context).textTheme.titleSmall,
                  ),
                ),
                IconButton(
                  onPressed: onRemove,
                  tooltip: l10n.stepRemove,
                  icon: const Icon(Icons.close),
                ),
                ReorderableDragStartListener(
                  index: index,
                  child: Padding(
                    padding: const EdgeInsets.all(12),
                    child: Icon(
                      Icons.drag_handle,
                      semanticLabel: l10n.stepMove,
                    ),
                  ),
                ),
              ],
            ),
            Padding(
              padding: const EdgeInsets.only(right: 8),
              child: step.isText ? _text(l10n) : _press(l10n),
            ),
          ],
        ),
      ),
    );
  }

  Widget _text(AppLocalizations l10n) => TextField(
    controller: step.text,
    onChanged: (_) => onChanged(),
    enableIMEPersonalizedLearning: false,
    // It would rewrite addresses and commands.
    autocorrect: false,
    keyboardType: TextInputType.multiline,
    minLines: 1,
    maxLines: 6,
    decoration: InputDecoration(
      border: const OutlineInputBorder(),
      labelText: l10n.stepTextLabel,
      errorText: showErrors && step.problem == _Problem.noText
          ? l10n.stepTextMissing
          : null,
    ),
  );

  Widget _press(AppLocalizations l10n) => Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    spacing: 8,
    children: [
      Wrap(
        spacing: 8,
        children: [
          for (final modifier in Keys.modifiers)
            FilterChip(
              label: Text(keyName(l10n, modifier, platform)),
              showCheckmark: false,
              selected: step.modifiers.contains(modifier),
              onSelected: (selected) {
                selected
                    ? step.modifiers.add(modifier)
                    : step.modifiers.remove(modifier);
                onChanged();
              },
            ),
        ],
      ),
      Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        spacing: 8,
        children: [
          Expanded(
            child: DropdownButtonFormField<int?>(
              initialValue: step.usage,
              isExpanded: true,
              decoration: InputDecoration(
                border: const OutlineInputBorder(),
                labelText: l10n.stepKey,
              ),
              items: [
                DropdownMenuItem(child: Text(l10n.stepOneCharacter)),
                for (final usage in namedKeys)
                  DropdownMenuItem(
                    value: usage,
                    child: Text(
                      keyName(l10n, usage, platform),
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
              ],
              onChanged: (usage) {
                step.usage = usage;
                onChanged();
              },
            ),
          ),
          if (step.usage == null)
            Expanded(
              child: TextField(
                controller: step.text,
                onChanged: (_) => onChanged(),
                // So that typing replaces the character.
                onTap: () => step.text.selection = TextSelection(
                  baseOffset: 0,
                  extentOffset: step.text.text.length,
                ),
                maxLength: 1,
                autocorrect: false,
                enableSuggestions: false,
                enableIMEPersonalizedLearning: false,
                decoration: InputDecoration(
                  border: const OutlineInputBorder(),
                  labelText: l10n.stepCharacter,
                  counterText: '',
                  errorMaxLines: 3,
                  errorText: !showErrors
                      ? null
                      : switch (step.problem) {
                          _Problem.noCharacter => l10n.stepCharacterMissing,
                          _Problem.noKey => l10n.stepCharacterNoKey,
                          _ => null,
                        },
                ),
              ),
            ),
        ],
      ),
    ],
  );
}
