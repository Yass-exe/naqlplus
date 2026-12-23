import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:naqlplus/app.dart';
import 'package:naqlplus/core/theme/theme_mode.dart';
import 'package:naqlplus/data/fake/fake_trip_repository.dart';
import 'package:naqlplus/data/models/trip.dart';
import 'package:naqlplus/data/providers.dart';
import 'package:naqlplus/data/repositories/trip_repository.dart';
import 'package:shared_preferences/shared_preferences.dart';

class _BrokenRepository implements TripRepository {
  @override
  Future<Trip?> nextBookedTrip() async => null;
  @override
  Future<List<Trip>> tomorrowTrips() => Future.error('offline');
  @override
  Future<Trip?> tripById(String id) => Future.error('offline');
}

Future<void> openApp(
  WidgetTester tester, {
  Size size = const Size(411, 914),
  double textScale = 1,
  Brightness brightness = Brightness.light,
  TripRepository? repository,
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
        tripRepositoryProvider.overrideWithValue(
          repository ?? FakeTripRepository(delay: Duration.zero),
        ),
      ],
      child: const NaqlPlusApp(),
    ),
  );
  await tester.pumpAndSettle();
}

Future<void> scrollTo(WidgetTester tester, Finder finder) async {
  await tester.scrollUntilVisible(
    finder,
    200,
    scrollable: find.byType(Scrollable).first,
  );
  await tester.pumpAndSettle();
}

void main() {
  setUp(() => SharedPreferences.setMockInitialValues({}));

  testWidgets('switches theme and remembers it', (tester) async {
    Brightness shown() =>
        Theme.of(tester.element(find.text('Where to next?'))).brightness;
    await openApp(tester);
    expect(shown(), Brightness.light);
    await tester.tap(find.byTooltip('Switch to dark mode'));
    await tester.pumpAndSettle();
    expect(shown(), Brightness.dark);

    // Close and reopen the app: the choice is still there.
    await tester.pumpWidget(const SizedBox());
    await openApp(tester);
    expect(shown(), Brightness.dark);
    await tester.tap(find.byTooltip('Switch to light mode'));
    await tester.pumpAndSettle();
    expect(shown(), Brightness.light);
  });

  testWidgets('opens a trip from home and comes back', (tester) async {
    await openApp(tester);
    await scrollTo(tester, find.text('Seat booked'));
    await tester.tap(find.text('Seat booked'));
    await tester.pumpAndSettle();
    expect(find.text('Sahel Transport'), findsOneWidget);
    expect(find.text('150 DA'), findsOneWidget);
    expect(find.text('Cancel for free before: Tomorrow, 05:00'), findsOne);

    await tester.tap(find.byTooltip('Back'));
    await tester.pumpAndSettle();
    expect(find.text('Sahel Transport'), findsNothing);
  });

  testWidgets('a full trip cannot be booked', (tester) async {
    await openApp(tester);
    await scrollTo(tester, find.text('Full'));
    await tester.tap(find.text('Full'));
    await tester.pumpAndSettle();
    final button = tester.widget<FilledButton>(find.byType(FilledButton));
    expect(button.onPressed, isNull);
    expect(find.text('This trip is full'), findsOneWidget);
  });

  testWidgets('swaps departure and destination', (tester) async {
    await openApp(tester);
    double y(String name) => tester.getTopLeft(find.text(name).first).dy;
    expect(y('Boumerdès'), lessThan(y('Algiers')));
    await tester.tap(find.byTooltip('Swap departure and destination'));
    await tester.pumpAndSettle();
    expect(y('Algiers'), lessThan(y('Boumerdès')));
  });

  testWidgets('offers a retry when trips fail to load', (tester) async {
    await openApp(tester, repository: _BrokenRepository());
    await scrollTo(tester, find.text('Try again'));
    expect(find.text("We couldn't load the trips."), findsOneWidget);
  });

  testWidgets('starts before Android knows the screen size', (tester) async {
    await openApp(tester, size: Size.zero);
    // Nothing can fit in no space, so overflow warnings are expected here.
    for (
      var e = tester.takeException();
      e != null;
      e = tester.takeException()
    ) {
      expect('$e', anyOf(contains('overflowed'), contains('Multiple')));
    }
    tester.view.physicalSize = const Size(411, 914);
    await tester.pumpAndSettle();
    expect(tester.takeException(), isNull);
    expect(find.text('Where to next?'), findsOneWidget);
  });

  for (final brightness in Brightness.values) {
    testWidgets('fits a small phone with large text, $brightness', (
      tester,
    ) async {
      await openApp(
        tester,
        size: const Size(320, 640),
        textScale: 1.6,
        brightness: brightness,
      );
      // Any overflow during these steps fails the test.
      await scrollTo(tester, find.text('1 seat left'));
      await tester.tap(find.text('1 seat left'));
      await tester.pumpAndSettle();
      expect(find.text('Book a seat'), findsOneWidget);
      await tester.tap(find.byTooltip('Back'));
      await tester.pumpAndSettle();
      await scrollTo(tester, find.text('Plan a group trip'));
    });
  }
}
