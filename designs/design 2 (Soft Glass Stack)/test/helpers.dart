import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:naqlplus/app.dart';
import 'package:naqlplus/core/theme/theme_mode.dart';
import 'package:naqlplus/data/fake/demo_pace.dart';
import 'package:naqlplus/data/providers.dart';
import 'package:naqlplus/data/repositories/trip_repository.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Opens the app on the login screen.
Future<void> openApp(
  WidgetTester tester, {
  Size size = const Size(411, 914),
  double textScale = 1,
  Brightness brightness = Brightness.light,
  TripRepository? trips,
  DateTime Function()? clock,
  DemoPace pace = const DemoPace(),
}) async {
  tester.view.physicalSize = size;
  tester.view.devicePixelRatio = 1;
  tester.platformDispatcher.textScaleFactorTestValue = textScale;
  tester.platformDispatcher.platformBrightnessTestValue = brightness;
  addTearDown(tester.view.reset);
  addTearDown(tester.platformDispatcher.clearAllTestValues);
  final preferences = await SharedPreferences.getInstance();
  await tester.pumpWidget(
    ProviderScope(
      retry: (_, _) => null,
      overrides: [
        sharedPreferencesProvider.overrideWithValue(preferences),
        mapTilesEnabledProvider.overrideWithValue(false),
        fakeDelayProvider.overrideWithValue(Duration.zero),
        demoPaceProvider.overrideWithValue(pace),
        if (clock != null) clockProvider.overrideWithValue(clock),
        if (trips != null) tripRepositoryProvider.overrideWithValue(trips),
      ],
      child: const NaqlPlusApp(),
    ),
  );
  await tester.pumpAndSettle();
}

/// Scrolls the page on top until [finder] can be tapped.
Future<void> scrollTo(WidgetTester tester, Finder finder) async {
  if (finder.evaluate().isEmpty) {
    await tester.scrollUntilVisible(
      finder,
      120,
      scrollable: find
          .descendant(
            of: find.byType(ListView).last,
            matching: find.byType(Scrollable),
          )
          .first,
    );
  }
  await Scrollable.ensureVisible(tester.element(finder.first), alignment: 0.5);
  await tester.pumpAndSettle();
}

Future<void> tapOn(WidgetTester tester, Finder finder) async {
  await scrollTo(tester, finder);
  await tester.tap(finder.first);
  await tester.pumpAndSettle();
}

Future<void> tapText(WidgetTester tester, String text) =>
    tapOn(tester, find.text(text));

/// Logs in as Amina and stops on Home.
Future<void> logInDemo(WidgetTester tester) async {
  await tapText(tester, 'Try the demo account');
  expect(find.text('Welcome, Amina'), findsOneWidget);
  await tapText(tester, "Let's go");
}

Future<void> type(WidgetTester tester, String label, String value) async {
  final field = find.widgetWithText(TextFormField, label);
  await tester.ensureVisible(field);
  await tester.enterText(field, value);
  await tester.pumpAndSettle();
}

/// Opens one page of the side bar from Home.
Future<void> openMenu(WidgetTester tester, String page) async {
  await tester.tap(find.byTooltip('Open menu'));
  await tester.pumpAndSettle();
  await tester.ensureVisible(find.text(page));
  await tester.pumpAndSettle();
  await tester.tap(find.text(page));
  await tester.pumpAndSettle();
}
