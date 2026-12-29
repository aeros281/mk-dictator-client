import 'dart:ui';

import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mkdictator/app.dart';
import 'package:mkdictator/input/keyboard_controller.dart';
import 'package:mkdictator/input/keys.dart';
import 'package:mkdictator/input/touchpad_recognizer.dart';
import 'package:mkdictator/l10n/app_localizations.dart';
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

    test('follows the available width', () {
      expect(choose(cover), isA<Tabs>());
      expect(choose(unfolded), isA<SideBySide>());
      // Unfolded, but in split screen.
      expect(choose(const Size(420, 820)), isA<Tabs>());
    });

    test('splits at the fold and keeps off a hinge', () {
      final result = choose(
        unfolded,
        const DisplayFeature(
          bounds: Rect.fromLTWH(400, 0, 30, 820),
          type: DisplayFeatureType.hinge,
          state: DisplayFeatureState.postureFlat,
        ),
      ) as SideBySide;
      expect((result.leftWidth, result.gap), (400, 30));
    });

    test('stacks only when half-folded', () {
      expect((choose(unfolded, halfOpened) as Stacked).topHeight, 410);
      final flat = fold(halfOpened.bounds, DisplayFeatureState.postureFlat);
      expect(choose(unfolded, flat), isA<SideBySide>());
    });
  });

  testWidgets('shows both panes when there is room', (tester) async {
    await show(tester, cover);
    expect(pad, findsOneWidget);
    expect(live, findsNothing);
    await tester.tap(find.text('Keyboard'));
    await tester.pumpAndSettle();
    expect(live, findsOneWidget);
    expect(pad, findsNothing);

    resize(tester, unfolded);
    await tester.pumpAndSettle();
    expect(pad, findsOneWidget);
    expect(live, findsOneWidget);
    expect(tester.takeException(), isNull);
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
    await show(tester, unfolded);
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

  testWidgets('live typing turns autocorrect off', (tester) async {
    await show(tester, unfolded);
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
    await tester.pumpWidget(
      App(
        settings: Settings(await SharedPreferences.getInstance()),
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
