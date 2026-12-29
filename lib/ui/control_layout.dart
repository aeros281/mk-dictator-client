import 'dart:ui' show DisplayFeature, DisplayFeatureState, DisplayFeatureType;

import 'package:material_ui/material_ui.dart';

/// How the touchpad and keyboard share the screen.
sealed class ControlArrangement {
  const ControlArrangement();

  static const wideWidth = 600.0;
  static const _smallestPane = 200.0;

  /// Chooses from the space available, never from the device type.
  ///
  /// [body] is the area below the app bar, in the same coordinates as
  /// [features].
  static ControlArrangement choose(Rect body, List<DisplayFeature> features) {
    for (final feature in features) {
      if (feature.type != DisplayFeatureType.fold &&
          feature.type != DisplayFeatureType.hinge) {
        continue;
      }
      final fold = feature.bounds;
      final acrossHeight = fold.top <= body.top && fold.bottom >= body.bottom;
      final acrossWidth = fold.left <= body.left && fold.right >= body.right;
      // Half-folded like a small laptop. When flat, a crease that only runs
      // across the screen is no reason to stack the panes.
      if (acrossWidth &&
          (feature.state == DisplayFeatureState.postureHalfOpened ||
              fold.height > 0) &&
          fold.top - body.top >= _smallestPane &&
          body.bottom - fold.bottom >= _smallestPane) {
        return Stacked(fold.top - body.top, fold.height);
      }
      if (acrossHeight &&
          fold.left - body.left >= _smallestPane &&
          body.right - fold.right >= _smallestPane) {
        return SideBySide(fold.left - body.left, fold.width);
      }
    }
    return body.width >= wideWidth
        ? SideBySide(body.width / 2, 0)
        : const Tabs();
  }
}

class Tabs extends ControlArrangement {
  const Tabs();
}

/// Keyboard on the left, touchpad on the right.
class SideBySide extends ControlArrangement {
  const SideBySide(this.leftWidth, this.gap);
  final double leftWidth;
  final double gap;
}

/// Keyboard above the fold, touchpad below it.
class Stacked extends ControlArrangement {
  const Stacked(this.topHeight, this.gap);
  final double topHeight;
  final double gap;
}

class ControlLayout extends StatefulWidget {
  const ControlLayout({
    super.key,
    required this.arrangement,
    required this.touchpad,
    required this.keyboard,
    required this.touchpadLabel,
    required this.keyboardLabel,
  });

  final ControlArrangement arrangement;
  final Widget touchpad;
  final Widget keyboard;
  final String touchpadLabel;
  final String keyboardLabel;

  @override
  State<ControlLayout> createState() => _ControlLayoutState();
}

class _ControlLayoutState extends State<ControlLayout>
    with SingleTickerProviderStateMixin {
  late final _tabs = TabController(length: 2, vsync: this);

  int _shownTab = 0;

  // Global keys move the panes between arrangements with their state.
  final _touchpadKey = GlobalKey();
  final _keyboardKey = GlobalKey();
  final _keyboardFocus = FocusNode(
    canRequestFocus: false,
    skipTraversal: true,
    debugLabel: 'keyboard pane',
  );

  @override
  void initState() {
    super.initState();
    _tabs.addListener(() {
      if (_tabs.index == _shownTab) return;
      if (_tabs.index == 0) FocusManager.instance.primaryFocus?.unfocus();
      setState(() => _shownTab = _tabs.index);
    });
  }

  @override
  void didUpdateWidget(ControlLayout oldWidget) {
    super.didUpdateWidget(oldWidget);
    // Folded while typing: keep showing what the user is typing into.
    if (widget.arrangement is Tabs &&
        oldWidget.arrangement is! Tabs &&
        _keyboardFocus.hasFocus) {
      _tabs.index = 1;
    }
  }

  @override
  void dispose() {
    _keyboardFocus.dispose();
    _tabs.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final touchpad = KeyedSubtree(key: _touchpadKey, child: widget.touchpad);
    final keyboard = Focus(
      key: _keyboardKey,
      focusNode: _keyboardFocus,
      child: widget.keyboard,
    );
    return switch (widget.arrangement) {
      Tabs() => Column(
        children: [
          TabBar(
            controller: _tabs,
            tabs: [
              Tab(text: widget.touchpadLabel),
              Tab(text: widget.keyboardLabel),
            ],
          ),
          Expanded(
            // No swiping between tabs: that would fight with the touchpad.
            child: IndexedStack(
              index: _tabs.index,
              sizing: StackFit.expand,
              children: [
                SafeArea(top: false, child: touchpad),
                SafeArea(top: false, child: keyboard),
              ],
            ),
          ),
        ],
      ),
      SideBySide(:final leftWidth, :final gap) => Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          SizedBox(
            width: leftWidth,
            child: SafeArea(top: false, right: false, child: keyboard),
          ),
          SizedBox(width: gap),
          Expanded(child: SafeArea(top: false, left: false, child: touchpad)),
        ],
      ),
      Stacked(:final topHeight, :final gap) => Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          SizedBox(
            height: topHeight,
            child: SafeArea(top: false, bottom: false, child: keyboard),
          ),
          SizedBox(height: gap),
          Expanded(child: SafeArea(top: false, child: touchpad)),
        ],
      ),
    };
  }
}
