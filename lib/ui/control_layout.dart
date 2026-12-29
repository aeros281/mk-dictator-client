import 'dart:ui' show DisplayFeature, DisplayFeatureState, DisplayFeatureType;

import 'package:material_ui/material_ui.dart';

/// How the touchpad, keyboard and macros share the screen.
sealed class ControlArrangement {
  const ControlArrangement();

  static const _smallestPane = 200.0;

  /// Tabs, so that the touchpad gets the whole screen, unless half-folded.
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
    }
    return const Tabs();
  }
}

class Tabs extends ControlArrangement {
  const Tabs();
}

/// Keyboard or macros above the fold, touchpad below it.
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
    required this.macros,
    required this.macrosLabel,
  });

  final ControlArrangement arrangement;
  final Widget touchpad;
  final Widget keyboard;
  final String touchpadLabel;
  final String keyboardLabel;
  final Widget macros;
  final String macrosLabel;

  @override
  State<ControlLayout> createState() => _ControlLayoutState();
}

class _ControlLayoutState extends State<ControlLayout>
    with TickerProviderStateMixin {
  static const _keyboardTab = 1;

  /// Touchpad, keyboard, macros.
  late final _tabs = TabController(length: 3, vsync: this);

  /// Keyboard, macros: the half above the fold.
  late final _upperTabs = TabController(length: 2, vsync: this);

  int _shownTab = 0;
  int _shownUpperTab = 0;

  // Global keys move the panes between arrangements with their state.
  final _touchpadKey = GlobalKey();
  final _keyboardKey = GlobalKey();
  final _macrosKey = GlobalKey();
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
      if (_tabs.index != _keyboardTab) _hidePhoneKeyboard();
      setState(() => _shownTab = _tabs.index);
    });
    _upperTabs.addListener(() {
      if (_upperTabs.index == _shownUpperTab) return;
      if (_upperTabs.index != 0) _hidePhoneKeyboard();
      setState(() => _shownUpperTab = _upperTabs.index);
    });
  }

  void _hidePhoneKeyboard() => FocusManager.instance.primaryFocus?.unfocus();

  @override
  void didUpdateWidget(ControlLayout oldWidget) {
    super.didUpdateWidget(oldWidget);
    final wasTabs = oldWidget.arrangement is Tabs;
    if (widget.arrangement is Tabs == wasTabs) return;
    if (wasTabs) {
      if (_tabs.index != 0) _upperTabs.index = _tabs.index - _keyboardTab;
    } else if (_keyboardFocus.hasFocus) {
      // Folded while typing: keep showing what the user is typing into.
      _tabs.index = _keyboardTab;
    } else if (_tabs.index != 0) {
      _tabs.index = _keyboardTab + _upperTabs.index;
    }
  }

  @override
  void dispose() {
    _keyboardFocus.dispose();
    _tabs.dispose();
    _upperTabs.dispose();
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
    final macros = KeyedSubtree(key: _macrosKey, child: widget.macros);
    return switch (widget.arrangement) {
      Tabs() => Column(
        children: [
          TabBar(
            controller: _tabs,
            tabs: [
              Tab(text: widget.touchpadLabel),
              Tab(text: widget.keyboardLabel),
              Tab(text: widget.macrosLabel),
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
                SafeArea(top: false, child: macros),
              ],
            ),
          ),
        ],
      ),
      Stacked(:final topHeight, :final gap) => Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          SizedBox(
            height: topHeight,
            child: Column(
              children: [
                TabBar(
                  controller: _upperTabs,
                  tabs: [
                    Tab(text: widget.keyboardLabel),
                    Tab(text: widget.macrosLabel),
                  ],
                ),
                Expanded(
                  child: SafeArea(
                    top: false,
                    bottom: false,
                    child: IndexedStack(
                      index: _upperTabs.index,
                      sizing: StackFit.expand,
                      children: [keyboard, macros],
                    ),
                  ),
                ),
              ],
            ),
          ),
          SizedBox(height: gap),
          Expanded(child: SafeArea(top: false, child: touchpad)),
        ],
      ),
    };
  }
}
