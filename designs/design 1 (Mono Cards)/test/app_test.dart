import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:naqlplus/app.dart';
import 'package:naqlplus/core/theme/theme_mode.dart';
import 'package:naqlplus/core/widgets/swipe_deck.dart';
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
  if (finder.evaluate().isEmpty) {
    await tester.scrollUntilVisible(
      finder,
      120,
      scrollable: find
          .descendant(
            of: find.byType(ListView).first,
            matching: find.byType(Scrollable),
          )
          .first,
    );
  }
  await tester.ensureVisible(finder);
  await tester.pumpAndSettle();
}

/// Opens the booked trip from the home screen.
Future<void> openBooked(WidgetTester tester) async {
  await scrollTo(tester, find.text('See trip').last);
  await tester.tap(find.text('See trip').last);
  await tester.pumpAndSettle();
}

/// Opens the trip that has no seats left.
Future<void> openFull(WidgetTester tester) async {
  for (var i = 0; i < 3; i++) {
    await scrollTo(tester, find.byTooltip('Next trip'));
    await tester.tap(find.byTooltip('Next trip'));
    await tester.pumpAndSettle();
  }
  await scrollTo(tester, find.text('See trip').last);
  await tester.tap(find.text('See trip').last);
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

  testWidgets('opens the booked trip and comes back', (tester) async {
    await openApp(tester);
    await openBooked(tester);
    expect(find.text('Book a seat'), findsOneWidget);
    expect(find.text('Sahel Transport'), findsWidgets);

    await tester.tap(find.byTooltip('Back'));
    await tester.pumpAndSettle();
    expect(find.text('Book a seat'), findsNothing);
  });

  testWidgets('a full trip cannot be booked', (tester) async {
    await openApp(tester);
    await openFull(tester);
    final button = tester.widget<FilledButton>(
      find.ancestor(
        of: find.text('This trip is full'),
        matching: find.byType(FilledButton),
      ),
    );
    expect(button.onPressed, isNull);
  });

  testWidgets('swaps departure and destination', (tester) async {
    await openApp(tester);
    await scrollTo(tester, find.byTooltip('Swap departure and destination'));
    // The names share a line, or wrap onto two when text is large.
    double x(String name) {
      final place = tester.getTopLeft(find.text(name).last);
      return place.dy * 1000 + place.dx;
    }

    expect(x('Boumerdès'), lessThan(x('Algiers')));
    await tester.tap(find.byTooltip('Swap departure and destination'));
    await tester.pumpAndSettle();
    expect(x('Algiers'), lessThan(x('Boumerdès')));
  });

  testWidgets('offers a retry when trips fail to load', (tester) async {
    await openApp(tester, repository: _BrokenRepository());
    await scrollTo(tester, find.text('Try again'));
    expect(find.text("We couldn't load the trips."), findsOneWidget);
  });

  testWidgets('flips the ticket to show the map on its back', (tester) async {
    await openApp(tester);
    expect(find.text('Show ticket'), findsNothing);
    await scrollTo(tester, find.text('Show map').last);
    await tester.tap(find.text('Show map').last);
    await tester.pumpAndSettle();
    await tester.tap(find.text('Show ticket'));
    await tester.pumpAndSettle();
    expect(find.text('Show ticket'), findsNothing);
  });

  testWidgets('swiping the top card shows the next one', (tester) async {
    await openApp(tester);
    expect(find.text('1 of 4'), findsOneWidget);
    await tester.drag(find.byType(SwipeDeck), const Offset(-260, 0));
    await tester.pumpAndSettle();
    expect(find.text('2 of 4'), findsOneWidget);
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
      // Any overflow during these steps fails the test.
      await openApp(
        tester,
        size: const Size(320, 640),
        textScale: 1.6,
        brightness: brightness,
      );
      await openFull(tester);
      await tester.tap(find.byTooltip('Back'));
      await tester.pumpAndSettle();
      await scrollTo(tester, find.text('Plan a group trip'));
    });
  }
}
