import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mkdictator/input/keys.dart';
import 'package:mkdictator/l10n/app_localizations.dart';
import 'package:mkdictator/macros/brand_catalog.dart';
import 'package:mkdictator/macros/macro.dart';
import 'package:mkdictator/macros/macro_runner.dart';
import 'package:mkdictator/macros/macro_store.dart';
import 'package:mkdictator/ui/icon_picker.dart';
import 'package:mkdictator/ui/macro_editor.dart';
import 'package:mkdictator/ui/macro_icon_view.dart';
import 'package:mkdictator/ui/macros_panel.dart';
import 'package:path_parsing/path_parsing.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'fake_sink.dart';

const youtube = Macro(
  name: 'Youtube',
  steps: [
    PressStep(character: 'T', modifiers: [Keys.control]),
    TextStep('youtube.com'),
    PressStep(usage: Keys.enter),
  ],
);
const youtubeLog = ['key 700e0 70017', 'type -0 "youtube.com"', 'key 70028'];

class _NoPath extends PathProxy {
  @override
  void moveTo(double x, double y) {}
  @override
  void lineTo(double x, double y) {}
  @override
  void cubicTo(
    double x1,
    double y1,
    double x2,
    double y2,
    double x3,
    double y3,
  ) {}
  @override
  void close() {}
}

void main() {
  late FakeSink sink;
  late MacroRunner runner;
  late MacroStore store;
  late SharedPreferences prefs;

  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    prefs = await SharedPreferences.getInstance();
    store = MacroStore(prefs);
    sink = FakeSink();
    runner = MacroRunner(sink);
  });
  tearDown(() => runner.dispose());

  group('runner', () {
    testWidgets('sends the steps in order, with a pause', (tester) async {
      final done = runner.run(youtube);
      expect(sink.log, youtubeLog.take(1));
      await tester.pump(MacroRunner.pause);
      expect(sink.log, youtubeLog.take(2));
      await tester.pump(MacroRunner.pause);
      expect(await done, isTrue);
      expect(sink.log, youtubeLog);
      expect(runner.running, isNull);
    });

    testWidgets('stopping sends nothing more', (tester) async {
      final done = runner.run(youtube);
      runner.stop();
      await tester.pump(MacroRunner.pause * 5);
      expect(await done, isFalse);
      expect(sink.log, youtubeLog.take(1));
    });

    testWidgets('a lost connection ends the macro', (tester) async {
      final done = runner.run(youtube);
      sink.open = false;
      await tester.pump(MacroRunner.pause);
      expect(await done, isFalse);
      sink.open = true;
      await tester.pump(MacroRunner.pause * 5);
      expect(sink.log, youtubeLog.take(1));
      expect(runner.running, isNull);
    });

    testWidgets('a second tap does not mix two macros', (tester) async {
      final done = runner.run(youtube);
      await runner.run(youtube);
      await tester.pump(MacroRunner.pause);
      await tester.pump(MacroRunner.pause);
      await done;
      expect(sink.log, youtubeLog);
    });

    test('a character without modifiers is typed as it is', () async {
      await runner.run(
        const Macro(
          name: 'a',
          steps: [PressStep(character: 'Ế')],
        ),
      );
      expect(sink.log, ['type -0 "Ế"']);
    });
  });

  test('macros and their icons are saved', () {
    store.add(youtube);
    store.add(
      const Macro(
        name: 'Brand',
        icon: BrandIcon(title: 'B', color: 0xff112233, size: 24, path: 'M0 0z'),
        steps: [TextStep('việt 😀\n')],
      ),
    );
    store.replace(
      0,
      Macro(name: 'Web', icon: const SymbolIcon('web'), steps: youtube.steps),
    );
    final loaded = MacroStore(prefs).macros;
    expect(
      loaded.map((m) => m.toJson().toString()),
      store.macros.map((m) => m.toJson().toString()),
    );
    expect((loaded[1].steps.single as TextStep).text, 'việt 😀\n');
    store.removeAt(0);
    expect(MacroStore(prefs).macros.single.name, 'Brand');
  });

  test('unreadable saved data does not stop the app', () async {
    await prefs.setString('macros', '[{"name": 1}]');
    expect(MacroStore(prefs).macros, isEmpty);
  });

  testWidgets('every brand icon can be drawn and found', (tester) async {
    final catalog = (await tester.runAsync(BrandCatalog.load))!;
    final all = catalog.search('');
    expect(all.length, greaterThan(3000));
    expect(all.first.title, 'YouTube');
    for (final icon in all) {
      writeSvgPathDataToPath(icon.path, _NoPath());
    }
    for (final (query, title) in [
      ('netfl', 'Netflix'),
      ('you tube', 'YouTube'),
      ('twitter', 'X'),
      ('windows', 'Windows'),
    ]) {
      expect(catalog.search(query).first.title, title);
    }
    expect(catalog.search('no such brand'), isEmpty);
  });

  Future<void> show(
    WidgetTester tester, {
    Size size = const Size(384, 832),
    double textScale = 1,
    Locale locale = const Locale('en'),
  }) async {
    tester.view
      ..devicePixelRatio = 1
      ..physicalSize = size;
    tester.platformDispatcher.textScaleFactorTestValue = textScale;
    addTearDown(tester.view.reset);
    addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);
    await tester.pumpWidget(
      MaterialApp(
        locale: locale,
        localizationsDelegates: const [
          AppLocalizations.delegate,
          ...GlobalMaterialLocalizations.delegates,
        ],
        supportedLocales: AppLocalizations.supportedLocales,
        home: Scaffold(
          body: MacrosPanel(
            store: store,
            runner: runner,
            platform: () => 'windows',
          ),
        ),
      ),
    );
  }

  Future<void> openPicker(WidgetTester tester, String tooltip) async {
    await tester.tap(find.byTooltip(tooltip));
    await tester.pump();
    // Reading the icons takes real time, which the test clock does not give.
    await tester.runAsync(BrandCatalog.load);
    await tester.pumpAndSettle();
  }

  Finder field(String label) => find.widgetWithText(TextField, label);

  testWidgets('create the YouTube macro, then run it', (tester) async {
    await show(tester);
    await tester.tap(find.text('New macro'));
    await tester.pumpAndSettle();
    await tester.enterText(field('Name'), 'Youtube');

    await openPicker(tester, 'Choose an icon');
    await tester.enterText(find.byType(TextField), 'youtube');
    await tester.pumpAndSettle();
    await tester.tap(find.text('YouTube'));
    await tester.pumpAndSettle();
    expect(find.byType(IconPicker), findsNothing);

    await tester.tap(find.text('Ctrl'));
    await tester.enterText(field('Character'), 'T');
    await tester.tap(find.text('Type text'));
    await tester.pumpAndSettle();
    await tester.enterText(field('Text to type'), 'youtube.com');
    final addPress = find.widgetWithText(OutlinedButton, 'Press a key');
    await tester.ensureVisible(addPress);
    await tester.tap(addPress);
    await tester.pumpAndSettle();
    final key = find.text('One character').last;
    await tester.ensureVisible(key);
    await tester.pumpAndSettle();
    await tester.tap(key);
    await tester.pumpAndSettle();
    await tester.tap(find.text('Enter').last);
    await tester.pumpAndSettle();
    await tester.tap(find.text('Save'));
    await tester.pumpAndSettle();

    final saved = store.macros.single;
    expect((saved.icon as BrandIcon).title, 'YouTube');
    expect(
      saved.steps.map((s) => '${s.toJson()}'),
      youtube.steps.map((s) => '${s.toJson()}'),
    );
    await tester.tap(find.text('Youtube'));
    await tester.pump(MacroRunner.pause);
    await tester.pump(MacroRunner.pause);
    expect(sink.log, youtubeLog);
    expect(tester.takeException(), isNull);
  });

  testWidgets('an incomplete macro is not saved', (tester) async {
    await show(tester);
    await tester.tap(find.text('New macro'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Save'));
    await tester.pumpAndSettle();
    expect(find.text('Enter a name'), findsOneWidget);
    expect(find.text('Enter one'), findsOneWidget);

    // A shortcut needs a key; a plain character does not.
    await tester.enterText(field('Name'), 'x');
    await tester.enterText(field('Character'), 'ế');
    await tester.tap(find.text('Ctrl'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Save'));
    await tester.pumpAndSettle();
    expect(find.textContaining('Not usable'), findsOneWidget);
    expect(store.macros, isEmpty);
    await tester.tap(find.text('Ctrl'));
    await tester.tap(find.text('Save'));
    await tester.pumpAndSettle();
    expect(store.macros, hasLength(1));
  });

  testWidgets('steps can be reordered and removed', (tester) async {
    store.add(youtube);
    await show(tester, size: const Size(853, 1200));
    await tester.tap(find.byTooltip('Edit Youtube'));
    await tester.pumpAndSettle();
    final handles = find.byIcon(Icons.drag_handle);
    final finger = await tester.startGesture(tester.getCenter(handles.last));
    await tester.pump(const Duration(milliseconds: 50));
    for (var i = 0; i < 20; i++) {
      await finger.moveBy(const Offset(0, -30));
      await tester.pump(const Duration(milliseconds: 16));
    }
    await finger.up();
    await tester.pumpAndSettle();
    await tester.tap(find.byTooltip('Remove step').last);
    await tester.pumpAndSettle();
    await tester.tap(find.text('Save'));
    await tester.pumpAndSettle();
    expect(store.macros.single.steps.map((s) => '${s.toJson()}'), [
      '${youtube.steps[2].toJson()}',
      '${youtube.steps[0].toJson()}',
    ]);
  });

  testWidgets('leaving asks only when something changed', (tester) async {
    store.add(youtube);
    await show(tester);
    Future<void> openAndLeave({required bool change}) async {
      await tester.tap(find.byTooltip('Edit Youtube'));
      await tester.pumpAndSettle();
      if (change) await tester.enterText(field('Name'), 'Other');
      await tester.binding.handlePopRoute();
      await tester.pumpAndSettle();
    }

    await openAndLeave(change: false);
    expect(find.byType(MacroEditor), findsNothing);
    await openAndLeave(change: true);
    await tester.tap(find.text('Cancel'));
    await tester.pumpAndSettle();
    expect(find.byType(MacroEditor), findsOneWidget);
    await tester.binding.handlePopRoute();
    await tester.pumpAndSettle();
    await tester.tap(find.text('Discard'));
    await tester.pumpAndSettle();
    expect(find.byType(MacroEditor), findsNothing);
    expect(store.macros.single.name, 'Youtube');
  });

  testWidgets('delete a macro after confirming', (tester) async {
    store.add(youtube);
    await show(tester);
    await tester.tap(find.byTooltip('Edit Youtube'));
    await tester.pumpAndSettle();
    await tester.tap(find.byTooltip('Delete'));
    await tester.pumpAndSettle();
    await tester.tap(find.widgetWithText(TextButton, 'Delete'));
    await tester.pumpAndSettle();
    expect(store.macros, isEmpty);
    expect(find.text('New macro'), findsOneWidget);
  });

  testWidgets('tells when the macro could not be sent', (tester) async {
    store.add(youtube);
    await show(tester);
    sink.open = false;
    await tester.tap(find.text('Youtube'));
    await tester.pump();
    expect(find.textContaining('did not finish'), findsOneWidget);
  });

  testWidgets('fits a small screen, large text and Vietnamese', (tester) async {
    store.add(youtube);
    await show(
      tester,
      size: const Size(320, 480),
      textScale: 2,
      locale: const Locale('vi'),
    );
    expect(tester.takeException(), isNull);
    await tester.tap(find.byTooltip('Sửa Youtube'));
    await tester.pumpAndSettle();
    expect(tester.takeException(), isNull);
    await openPicker(tester, 'Chọn biểu tượng');
    expect(find.byType(MacroIconView), findsWidgets);
    expect(tester.takeException(), isNull);
  });
}
