import 'package:flutter/services.dart';

import 'macro.dart';

/// The brand icons in the app, built by tool/build_icons.dart.
class BrandCatalog {
  BrandCatalog._(this._entries);

  static Future<BrandCatalog>? _loaded;

  final List<({BrandIcon icon, List<String> words})> _entries;

  /// Loaded on first use, since only the icon picker needs it.
  static Future<BrandCatalog> load() => _loaded ??= _load();

  static Future<BrandCatalog> _load() async {
    final data = await rootBundle.loadString(
      'assets/icons/brands.tsv',
      cache: false,
    );
    return BrandCatalog._([
      for (final line in data.split('\n'))
        if (line.trimRight().split('\t') case [
          final title,
          final words,
          final hex,
          final size,
          final path,
        ])
          (
            icon: BrandIcon(
              title: title,
              color: 0xff000000 | int.parse(hex, radix: 16),
              size: int.parse(size),
              path: path,
            ),
            words: [simplify(title), simplify(words)],
          ),
    ]);
  }

  /// Popular icons first when [query] is empty, otherwise the best matches.
  List<BrandIcon> search(String query) {
    final wanted = simplify(query);
    final starts = <BrandIcon>[];
    final contains = <BrandIcon>[];
    for (final (:icon, :words) in _entries) {
      if (words.any((word) => word.startsWith(wanted))) {
        starts.add(icon);
      } else if (words.any((word) => word.contains(wanted))) {
        contains.add(icon);
      }
    }
    return starts..addAll(contains);
  }

  /// So that "you tube" and "disney+" find their icons.
  static String simplify(String text) =>
      text.toLowerCase().replaceAll(RegExp(r'[\s\-_.+!&]'), '');
}
