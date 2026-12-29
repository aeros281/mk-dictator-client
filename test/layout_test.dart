import 'dart:ui';

import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mkdictator/app.dart';
import 'package:mkdictator/input/keyboard_controller.dart';
import 'package:mkdictator/input/keys.dart';
import 'package:mkdictator/input/touchpad_recognizer.dart';
import 'package:mkdictator/l10n/app_localizations.dart';
import 'package:mkdictator/macros/macro_store.dart';
import 'package:mkdictator/remote/remote_client.dart';
import 'package:mkdictator/settings.dart';
import 'package:mkdictator/ui/connect_screen.dart';
import 'package:mkdictator/ui/control_layout.dart';
import 'package:mkdictator/ui/keyboard_panel.dart';
import 'package:mkdictator/ui/touchpad_panel.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'fake_sink.dart';

const cover = Size(384, 832);
const unfolded = Size(853, 820);

DisplayFeature fold(Rect bounds, DisplayFeatureState state) =>
    DisplayFeature(bounds: bounds, type: DisplayFeatureType.fold, state: state);

final halfOpened = fold(
  const Rect.fromLTWH(0, 410, 853, 0),
  DisplayFeatureState.postureHalfOpened,
);

/// Both panes in the real layout, on a fake connection.
class Harness extends StatelessWidget {
  const Harness(this.sink, this.touchpad, this.keyboard, {super.key});

  final FakeSink sink;
  final TouchpadRecognizer touchpad;
  final KeyboardController keyboard;

  @override
  Widget build(BuildContext context) => MaterialApp(
    localizationsDelegates: const [
      AppLocalizations.delegate,
      ...GlobalMaterialLocalizations.delegates,
    ],
    supportedLocales: AppLocalizations.supportedLocales,
    home: Scaffold(
      body: Builder(
        builder: (context) => ControlLayout(
          arrangement: ControlArrangement.choose(
            Offset.zero & MediaQuery.sizeOf(context),
            MediaQuery.displayFeaturesOf(context),
          ),
          touchpadLabel: 'Touchpad',
          keyboardLabel: 'Keyboard',
          touchpad: TouchpadPanel(sink: sink, touchpad: touchpad),
          keyboard: KeyboardPanel(keyboard: keyboard, platform: 'windows'),
          macrosLabel: 'Macros',
          macros: const Text('macro pane'),
        ),
      ),
    ),
  );
}

void main() {
  late FakeSink sink;
  late KeyboardController keyboard;

  void resize(
    WidgetTester tester,
    Size size, [
    List<DisplayFeature> features = const [],
  ]) {
    tester.view
      ..devicePixelRatio = 1
      ..physicalSize = size
      ..displayFeatures = features;
  }

  Future<void> show(
    WidgetTester tester,
    Size size, [
    List<DisplayFeature> features = const [],
  ]) async {
    addTearDown(tester.view.reset);
    resize(tester, size, features);
    sink = FakeSink();
    keyboard = KeyboardController(sink);
    addTearDown(keyboard.dispose);
    await tester.pumpWidget(Harness(sink, TouchpadRecognizer(sink), keyboard));
  }

  final pad = find.textContaining('Tap to click');
  final live = find.widgetWithText(TextField, 'Type live');

  group('arrangement', () {
    ControlArrangement choose(Size size, [DisplayFeature? feature]) =>
        ControlArrangement.choose(Offset.zero & size, [?feature]);

    test('one pane at a time on every flat screen', () {
      expect(choose(cover), isA<Tabs>());
      expect(choose(unfolded), isA<Tabs>());
      expect(choose(unfolded.flipped), isA<Tabs>());
    });

    test('a fold between left and right does not split the screen', () {
      for (final state in [
        DisplayFeatureState.postureFlat,
        DisplayFeatureState.postureHalfOpened,
      ]) {
        final feature = fold(const Rect.fromLTWH(426, 0, 0, 820), state);
        expect(choose(unfolded, feature), isA<Tabs>());
      }
    });

    test('stacks only when half-folded', () {
      expect((choose(unfolded, halfOpened) as Stacked).topHeight, 410);
      final flat = fold(halfOpened.bounds, DisplayFeatureState.postureFlat);
      expect(choose(unfolded, flat), isA<Tabs>());
    });
  });

  Future<void> openKeyboard(WidgetTester tester) async {
    await tester.tap(find.text('Keyboard'));
    await tester.pumpAndSettle();
  }

  testWidgets('each pane gets the whole width', (tester) async {
    for (final size in [cover, unfolded]) {
      await show(tester, size);
      expect(tester.getSize(find.byType(TouchpadPanel)).width, size.width);
      expect(live, findsNothing);
      await openKeyboard(tester);
      expect(tester.getSize(find.byType(KeyboardPanel)).width, size.width);
      expect(pad, findsNothing);
      expect(tester.takeException(), isNull);
      await tester.pumpWidget(const SizedBox());
    }
  });

  testWidgets('function keys take one row, or two on a narrow screen', (
    tester,
  ) async {
    double top(String key) => tester.getRect(find.text(key)).top;
    await show(tester, unfolded);
    await openKeyboard(tester);
    expect(top('F12'), top('F1'));
    await tester.tap(find.text('Alt'));
    await tester.tap(find.text('F4'));
    expect(sink.log, ['key 700e2 7003d']);

    resize(tester, cover);
    await tester.pumpAndSettle();
    expect(top('F6'), top('F1'));
    expect(top('F12'), greaterThan(top('F1')));
    expect(tester.takeException(), isNull);
  });

  testWidgets('media keys leave typed text and modifiers alone', (
    tester,
  ) async {
    await show(tester, unfolded);
    await openKeyboard(tester);
    await tester.showKeyboard(live);
    tester.testTextInput.enterText('${KeyboardController.placeholder}abc');
    await tester.tap(find.text('Ctrl'));
    sink.take();
    await tester.tap(find.bySemanticsLabel('Brightness up'));
    await tester.tap(find.bySemanticsLabel('Volume down'));
    expect(sink.take(), ['key c006f', 'key c00ea']);
    expect(keyboard.live.text, endsWith('abc'));
    expect(keyboard.isActive(Keys.control), isTrue);

    // Holding play must not switch it on and off.
    await tester.pump();
    final finger = await tester.startGesture(
      tester.getCenter(find.bySemanticsLabel('Play or pause')),
    );
    await tester.pump(const Duration(seconds: 1));
    await finger.up();
    expect(sink.log, ['key c00cd']);
  });

  testWidgets('half-folded: keyboard above the fold, touchpad below', (
    tester,
  ) async {
    await show(tester, unfolded, [halfOpened]);
    expect(tester.getRect(live).bottom, lessThan(410));
    expect(tester.getRect(find.byType(TouchpadPanel)).top, 410);
  });

  testWidgets('typed text, focus and modifiers survive folding', (
    tester,
  ) async {
    await show(tester, unfolded);
    await openKeyboard(tester);
    await tester.showKeyboard(live);
    tester.testTextInput.enterText('${KeyboardController.placeholder}abc');
    await tester.tap(find.text('Ctrl'));
    final batch = find.widgetWithText(TextField, 'Type first, then send');
    await tester.enterText(batch, 'draft');
    await tester.pump();

    resize(tester, cover);
    await tester.pumpAndSettle();
    resize(tester, unfolded, [halfOpened]);
    await tester.pumpAndSettle();
    expect(keyboard.live.text, endsWith('abc'));
    expect(keyboard.batch.text, 'draft');
    expect(keyboard.isActive(Keys.control), isTrue);
    expect(sink.log, ['type -0 "abc"']);
  });

  testWidgets('folding while typing opens the keyboard tab', (tester) async {
    await show(tester, unfolded, [halfOpened]);
    await tester.showKeyboard(live);
    resize(tester, cover);
    await tester.pumpAndSettle();
    expect(live, findsOneWidget);
    expect(pad, findsNothing);
    expect(tester.testTextInput.isVisible, isTrue);
    await tester.tap(find.text('Touchpad'));
    await tester.pumpAndSettle();
    expect(pad, findsOneWidget);
    expect(tester.testTextInput.isVisible, isFalse);
  });

  testWidgets('the macros tab stays open through folding', (tester) async {
    final macros = find.text('macro pane');
    await show(tester, unfolded);
    await openKeyboard(tester);
    await tester.showKeyboard(live);
    await tester.tap(find.text('Macros'));
    await tester.pumpAndSettle();
    expect(macros, findsOneWidget);
    expect(live, findsNothing);
    // The hidden live field must not keep taking input.
    expect(tester.testTextInput.isVisible, isFalse);

    resize(tester, unfolded, [halfOpened]);
    await tester.pumpAndSettle();
    expect(macros, findsOneWidget);
    expect(tester.getRect(find.byType(TouchpadPanel)).top, 410);

    resize(tester, cover);
    await tester.pumpAndSettle();
    expect(macros, findsOneWidget);
    expect(pad, findsNothing);

    resize(tester, unfolded, [halfOpened]);
    await tester.pumpAndSettle();
    await tester.tap(find.text('Keyboard'));
    await tester.pumpAndSettle();
    expect(live, findsOneWidget);
    resize(tester, cover);
    await tester.pumpAndSettle();
    expect(live, findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('live typing turns autocorrect off', (tester) async {
    await show(tester, unfolded);
    await openKeyboard(tester);
    expect(tester.widget<TextField>(live).autocorrect, isFalse);
  });

  testWidgets('folding during a drag releases the button without a click', (
    tester,
  ) async {
    await show(tester, unfolded);
    final at = tester.getCenter(pad);
    await tester.tapAt(at);
    final finger = await tester.startGesture(at);
    await finger.moveBy(const Offset(30, 0));
    expect(sink.take(), ['left click', 'left press', 'move 48.00 0.00']);
    resize(tester, cover);
    await tester.pump();
    await finger.moveBy(const Offset(30, 0));
    await finger.up();
    expect(sink.log, ['left release']);
  });

  testWidgets('mouse buttons hold while touched', (tester) async {
    await show(tester, cover);
    final finger = await tester.startGesture(
      tester.getCenter(find.bySemanticsLabel('Right button')),
    );
    expect(sink.log, ['right press']);
    await finger.cancel();
    expect(sink.log, ['right press', 'right release']);
  });

  testWidgets('holding a key repeats it until released', (tester) async {
    await show(tester, unfolded);
    await openKeyboard(tester);
    final finger = await tester.startGesture(
      tester.getCenter(find.text('Del')),
    );
    await tester.pump(const Duration(milliseconds: 600));
    await tester.pump(const Duration(milliseconds: 200));
    await finger.up();
    final count = sink.take().length;
    expect(count, greaterThan(2));
    await tester.pump(const Duration(seconds: 1));
    expect(sink.log, isEmpty);
  });

  testWidgets('first start asks for a computer, in Vietnamese too', (
    tester,
  ) async {
    tester.platformDispatcher.localesTestValue = const [Locale('vi')];
    addTearDown(tester.platformDispatcher.clearLocalesTestValue);
    SharedPreferences.setMockInitialValues({});
    final client = RemoteClient();
    addTearDown(client.dispose);
    final prefs = await SharedPreferences.getInstance();
    await tester.pumpWidget(
      App(
        settings: Settings(prefs),
        macros: MacroStore(prefs),
        client: client,
        keepScreenOn: (_) {},
      ),
    );
    await tester.pumpAndSettle();
    expect(find.byType(ConnectScreen), findsOneWidget);
    await tester.enterText(find.byType(TextField), 'not valid');
    await tester.tap(find.text('Kết nối'));
    await tester.pump();
    expect(find.textContaining('Nhập địa chỉ'), findsOneWidget);
  });
}
