import '../input/keys.dart';

/// Steps the user saved under a name, such as Ctrl+T, "youtube.com", Enter.
class Macro {
  const Macro({required this.name, this.icon, required this.steps});

  factory Macro.fromJson(Map<String, Object?> json) => Macro(
    name: json['name'] as String,
    icon: switch (json['icon']) {
      final Map<String, Object?> icon => MacroIcon.fromJson(icon),
      _ => null,
    },
    steps: [
      for (final step in json['steps'] as List)
        MacroStep.fromJson(step as Map<String, Object?>),
    ],
  );

  final String name;

  /// Null shows the first letter of [name].
  final MacroIcon? icon;
  final List<MacroStep> steps;

  Map<String, Object?> toJson() => {
    'name': name,
    if (icon != null) 'icon': icon!.toJson(),
    'steps': [for (final step in steps) step.toJson()],
  };
}

sealed class MacroStep {
  const MacroStep();

  factory MacroStep.fromJson(Map<String, Object?> json) => switch (json) {
    {'text': final String text} => TextStep(text),
    _ => PressStep(
      character: json['character'] as String? ?? '',
      usage: json['usage'] as int?,
      modifiers: (json['modifiers'] as List? ?? const []).cast<int>(),
    ),
  };

  Map<String, Object?> toJson();
}

/// One key or character, with or without modifiers.
class PressStep extends MacroStep {
  const PressStep({this.character = '', this.usage, this.modifiers = const []});

  /// Used when [usage] is null.
  final String character;

  /// A key that has no character, such as Enter.
  final int? usage;
  final List<int> modifiers;

  /// The key to click, or null if [character] has none.
  int? get key => usage ?? Keys.forCharacter(character);

  /// Whether the character is typed as text, which works on any layout.
  bool get isPlainCharacter => usage == null && modifiers.isEmpty;

  @override
  Map<String, Object?> toJson() => {
    if (usage != null) 'usage': usage else 'character': character,
    if (modifiers.isNotEmpty) 'modifiers': modifiers,
  };
}

class TextStep extends MacroStep {
  const TextStep(this.text);

  final String text;

  @override
  Map<String, Object?> toJson() => {'text': text};
}

sealed class MacroIcon {
  const MacroIcon();

  factory MacroIcon.fromJson(Map<String, Object?> json) => switch (json) {
    {'symbol': final String name} => SymbolIcon(name),
    _ => BrandIcon(
      title: json['title'] as String,
      color: json['color'] as int,
      size: json['size'] as int,
      path: json['path'] as String,
    ),
  };

  Map<String, Object?> toJson();
}

/// A built-in icon, by its name in `macroSymbols`.
class SymbolIcon extends MacroIcon {
  const SymbolIcon(this.name);

  final String name;

  @override
  Map<String, Object?> toJson() => {'symbol': name};
}

/// A logo. The path is saved with the macro, so the macro keeps its icon even
/// if a later version of the app no longer includes it.
class BrandIcon extends MacroIcon {
  const BrandIcon({
    required this.title,
    required this.color,
    required this.size,
    required this.path,
  });

  final String title;

  /// 0xAARRGGBB
  final int color;

  /// Width and height of the SVG view box.
  final int size;

  /// SVG path data.
  final String path;

  @override
  Map<String, Object?> toJson() => {
    'title': title,
    'color': color,
    'size': size,
    'path': path,
  };
}
