import 'package:material_ui/material_ui.dart';
import 'package:path_parsing/path_parsing.dart';

import '../macros/macro.dart';

/// Built-in icons by the name saved in a macro. Do not rename or remove any.
const macroSymbols = <String, IconData>{
  'web': Icons.language,
  'search': Icons.search,
  'home': Icons.home,
  'star': Icons.star,
  'heart': Icons.favorite,
  'bolt': Icons.bolt,
  'play': Icons.play_arrow,
  'pause': Icons.pause,
  'music': Icons.music_note,
  'video': Icons.movie,
  'tv': Icons.tv,
  'game': Icons.sports_esports,
  'camera': Icons.photo_camera,
  'image': Icons.image,
  'screenshot': Icons.screenshot_monitor,
  'microphone': Icons.mic,
  'volume': Icons.volume_up,
  'mail': Icons.mail,
  'chat': Icons.chat,
  'call': Icons.call,
  'people': Icons.people,
  'calendar': Icons.calendar_month,
  'clock': Icons.schedule,
  'map': Icons.map,
  'news': Icons.newspaper,
  'book': Icons.menu_book,
  'shopping': Icons.shopping_cart,
  'work': Icons.work,
  'school': Icons.school,
  'folder': Icons.folder,
  'document': Icons.description,
  'edit': Icons.edit,
  'copy': Icons.content_copy,
  'paste': Icons.content_paste,
  'cut': Icons.content_cut,
  'save': Icons.save,
  'print': Icons.print,
  'undo': Icons.undo,
  'redo': Icons.redo,
  'refresh': Icons.refresh,
  'download': Icons.download,
  'cloud': Icons.cloud,
  'code': Icons.code,
  'terminal': Icons.terminal,
  'bug': Icons.bug_report,
  'calculator': Icons.calculate,
  'keyboard': Icons.keyboard,
  'computer': Icons.computer,
  'window': Icons.window,
  'fullscreen': Icons.fullscreen,
  'close': Icons.close,
  'lock': Icons.lock,
  'power': Icons.power_settings_new,
  'settings': Icons.settings,
};

/// A macro's icon, or the first letter of [name] without one.
class MacroIconView extends StatelessWidget {
  const MacroIconView({
    super.key,
    required this.icon,
    this.name = '',
    this.size = 36,
  });

  final MacroIcon? icon;
  final String name;
  final double size;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final symbol = switch (icon) {
      SymbolIcon(:final name) => macroSymbols[name],
      _ => null,
    };
    // The name is always next to the icon or read out by its button.
    return ExcludeSemantics(
      child: SizedBox.square(
        dimension: size,
        child: switch (icon) {
          BrandIcon(:final path, size: final viewBox, :final color) =>
            CustomPaint(
              painter: _PathPainter(
                path,
                viewBox,
                _visible(Color(color), colors),
              ),
            ),
          _ when symbol != null => Icon(
            symbol,
            size: size,
            color: colors.primary,
          ),
          _ => DecoratedBox(
            decoration: BoxDecoration(
              color: colors.primary,
              shape: BoxShape.circle,
            ),
            child: Center(
              child: Text(
                name.trim().characters.take(1).toString().toUpperCase(),
                textScaler: TextScaler.noScaling,
                style: TextStyle(
                  color: colors.onPrimary,
                  fontSize: size / 2,
                  height: 1,
                ),
              ),
            ),
          ),
        },
      ),
    );
  }

  /// Some logos are black or nearly white and would vanish in one theme.
  static Color _visible(Color color, ColorScheme colors) {
    final a = color.computeLuminance() + 0.05;
    final b = colors.surfaceContainerHigh.computeLuminance() + 0.05;
    final contrast = a > b ? a / b : b / a;
    return contrast < 1.5 ? colors.onSurface : color;
  }
}

class _PathPainter extends CustomPainter {
  _PathPainter(this.data, this.viewBox, this.color);

  final String data;
  final int viewBox;
  final Color color;

  late final Path _path = () {
    final builder = _PathBuilder();
    writeSvgPathDataToPath(data, builder);
    return builder.path;
  }();

  @override
  void paint(Canvas canvas, Size size) {
    canvas
      ..scale(size.width / viewBox, size.height / viewBox)
      ..drawPath(_path, Paint()..color = color);
  }

  @override
  bool shouldRepaint(_PathPainter old) =>
      data != old.data || viewBox != old.viewBox || color != old.color;
}

class _PathBuilder extends PathProxy {
  final path = Path();

  @override
  void moveTo(double x, double y) => path.moveTo(x, y);

  @override
  void lineTo(double x, double y) => path.lineTo(x, y);

  @override
  void cubicTo(
    double x1,
    double y1,
    double x2,
    double y2,
    double x3,
    double y3,
  ) => path.cubicTo(x1, y1, x2, y2, x3, y3);

  @override
  void close() => path.close();
}
