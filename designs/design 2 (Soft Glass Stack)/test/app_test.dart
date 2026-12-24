import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:naqlplus/data/models/stop.dart';
import 'package:naqlplus/data/models/trip.dart';
import 'package:naqlplus/data/repositories/trip_repository.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'helpers.dart';

class _BrokenTrips implements TripRepository {
  @override
  Future<List<Stop>> stops() => Future.error('offline');
  @override
  Future<List<Trip>> search({
    required String fromId,
    required String toId,
    required DateTime day,
  }) => Future.error('offline');
  @override
  Future<Trip?> tripById(String id) => Future.error('offline');
}

void main() {
  setUp(() => SharedPreferences.setMockInitialValues({}));

  testWidgets('refuses a wrong password', (tester) async {
    await openApp(tester);
    await type(tester, 'Phone or username', 'amina');
    await type(tester, 'Password', 'not-the-one');
    await tapText(tester, 'Log in');
    expect(find.text("That login and password don't match."), findsOneWidget);
  });

  testWidgets('a new passenger is greeted by name and starts empty', (
    tester,
  ) async {
    await openApp(tester);
    await tapText(tester, 'New here? Create an account');
    expect(find.text('Welcome, your name'), findsOneWidget);

    // Nothing is accepted while the form is empty.
    await tapText(tester, 'Create account');
    expect(find.text('Use between 2 and 24 characters.'), findsOneWidget);

    await type(tester, 'What should we call you?', 'Yanis');
    expect(find.text('Welcome, Yanis'), findsOneWidget);
    await type(tester, 'Username', 'Yanis.dz');
    await type(tester, 'Phone number', '+213 661 22 33 44');
    await type(tester, 'Password', 'longenough');
    await tapText(tester, 'Create account');

    // The welcome page, with the name in its own colour.
    final title = tester.widget<Text>(find.text('Welcome, Yanis'));
    final name = (title.textSpan! as TextSpan).children![1] as TextSpan;
    expect(name.text, 'Yanis');
    expect(name.style?.color, isNotNull);

    await tapText(tester, "Let's go");
    await scrollTo(
      tester,
      find.text('Your trips will appear here after you travel.'),
    );

    await tester.tap(find.byTooltip('Open profile'));
    await tester.pumpAndSettle();
    expect(find.text('@yanis.dz'), findsOneWidget);
    expect(find.text('0661 22 33 44'), findsOneWidget);
  });

  testWidgets('refuses a username that is taken', (tester) async {
    await openApp(tester);
    await tapText(tester, 'New here? Create an account');
    await type(tester, 'What should we call you?', 'Other');
    await type(tester, 'Username', 'amina');
    await type(tester, 'Phone number', '0770112233');
    await type(tester, 'Password', 'longenough');
    await tapText(tester, 'Create account');
    expect(
      find.text('This username is taken. Try another one.'),
      findsOneWidget,
    );
  });

  testWidgets('profile icon stays put, a swipe opens it, and logs out', (
    tester,
  ) async {
    await openApp(tester);
    await logInDemo(tester);
    final icon = find.byTooltip('Open profile');
    final before = tester.getCenter(icon);
    await tester.drag(find.byType(ListView), const Offset(0, -400));
    await tester.pumpAndSettle();
    expect(tester.getCenter(icon), before);

    // Left to right, starting in the middle of the screen.
    await tester.dragFrom(const Offset(120, 500), const Offset(280, 0));
    await tester.pumpAndSettle();
    expect(find.text('@amina'), findsOneWidget);

    // Android's Back button only closes the profile.
    await tester.binding.handlePopRoute();
    await tester.pumpAndSettle();
    expect(find.text('@amina'), findsNothing);
    expect(icon, findsOneWidget);

    await tester.tap(icon);
    await tester.pumpAndSettle();
    await tester.tap(find.text('Log out'));
    await tester.pumpAndSettle();
    expect(find.text('Try the demo account'), findsOneWidget);
  });

  testWidgets('from login to arrival', (tester) async {
    await openApp(tester);
    await logInDemo(tester);
    await tapText(tester, 'Find a trip');

    // Boumerdès to Tizi Ouzou.
    await tapText(tester, 'Going to');
    await tester.enterText(find.byType(TextField).last, 'tizi');
    await tester.pumpAndSettle();
    await tester.tap(find.text('Tizi Ouzou').last);
    await tester.pumpAndSettle();
    await tapText(tester, 'See buses');
    expect(find.text('Tomorrow, 6 buses'), findsOneWidget);

    // Sorted by price, the cheapest opens first: 180 - 20.
    await tapText(tester, 'Price');
    final prices = tester
        .widgetList<Text>(find.textContaining(' DA'))
        .map((text) => int.parse(text.data!.split(' ').first))
        .toList();
    expect(prices.first, 160);
    expect(prices, [...prices]..sort());

    await tapText(tester, 'See trip');
    await tapOn(tester, find.byTooltip('One place more'));
    expect(find.text('2 places'), findsOneWidget);
    expect(find.text('320 DA'), findsNWidgets(2));
    await tapText(tester, 'Book 2 seats');

    expect(find.text("You're booked, Amina"), findsOneWidget);
    await tapText(tester, 'Preview travel day');
    expect(find.text('Time to board'), findsOneWidget);
    await tapText(tester, 'Demo: next step');
    expect(find.text('On the way'), findsOneWidget);
    await tapText(tester, 'Demo: next step');
    expect(find.text("You've arrived"), findsOneWidget);
    await tapText(tester, 'Finish trip');

    // Home again, with the trip in the history.
    await scrollTo(tester, find.text('Your past trips'));
    expect(find.text('Tomorrow, 320 DA'), findsOneWidget);
  });

  testWidgets('Back from a trip returns to the results', (tester) async {
    await openApp(tester);
    await logInDemo(tester);
    await tapText(tester, 'Find a trip');
    await tapText(tester, 'See buses');
    await tapText(tester, 'See trip');
    await tester.tap(find.byTooltip('Back'));
    await tester.pumpAndSettle();
    expect(find.text('See trip'), findsOneWidget);
  });

  testWidgets('says so when no bus runs', (tester) async {
    await openApp(tester);
    await logInDemo(tester);
    await tapText(tester, 'Find a trip');
    await tapText(tester, 'Going to');
    await tester.tap(find.text('Tipaza').last);
    await tester.pumpAndSettle();
    await tapText(tester, 'See buses');
    expect(find.text('No trips this time'), findsOneWidget);
    await tapText(tester, 'Change my search');
    expect(find.text('Leaving from'), findsOneWidget);
  });

  testWidgets('a full trip cannot be booked', (tester) async {
    await openApp(tester);
    await logInDemo(tester);
    await tapText(tester, 'Find a trip');
    await tapText(tester, 'See buses');
    await tapText(tester, '08:00');
    await tapText(tester, 'See trip');
    final button = tester.widget<FilledButton>(
      find.widgetWithText(FilledButton, 'This trip is full'),
    );
    expect(button.onPressed, isNull);
  });

  testWidgets('cancels a booking from home', (tester) async {
    await openApp(tester);
    await logInDemo(tester);
    await tapText(tester, 'See booking');
    expect(find.text('NQ-4821'), findsOneWidget);
    await tapText(tester, 'Cancel booking');
    await tester.tap(find.widgetWithText(TextButton, 'Cancel booking'));
    await tester.pumpAndSettle();
    expect(find.text('Canceled'), findsOneWidget);
    await tapText(tester, 'Back to home');
    expect(find.text('See booking'), findsNothing);
  });

  testWidgets('cancelling closes 2 hours before departure', (tester) async {
    // Booked for 07:00 the next day.
    var now = DateTime(2027, 1, 10, 20);
    await openApp(tester, clock: () => now);
    await logInDemo(tester);
    now = DateTime(2027, 1, 11, 5, 1);
    await tapText(tester, 'See booking');
    await scrollTo(tester, find.text('Cancel booking'));
    expect(
      tester
          .widget<OutlinedButton>(
            find.widgetWithText(OutlinedButton, 'Cancel booking'),
          )
          .onPressed,
      isNull,
    );
    expect(
      find.text('Free cancellation has ended for this trip.'),
      findsOneWidget,
    );
  });

  testWidgets('switches theme and remembers it', (tester) async {
    Brightness shown() =>
        Theme.of(tester.element(find.byType(Scaffold).first)).brightness;
    await openApp(tester);
    await logInDemo(tester);
    expect(shown(), Brightness.light);
    await tester.tap(find.byTooltip('Switch to dark mode'));
    await tester.pumpAndSettle();
    expect(shown(), Brightness.dark);

    // Close and reopen the app: the choice is still there.
    await tester.pumpWidget(const SizedBox());
    await openApp(tester);
    expect(shown(), Brightness.dark);
  });

  testWidgets('offers a retry when trips fail to load', (tester) async {
    await openApp(tester, trips: _BrokenTrips());
    await logInDemo(tester);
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
    expect(find.text('Welcome to NaqlPlus'), findsOneWidget);
  });
}
