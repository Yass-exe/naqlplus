import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:naqlplus/data/fake/demo_pace.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'helpers.dart';

/// Fast enough for a test, slow enough to act during each step.
const _step = Duration(seconds: 10);
const _pace = DemoPace.all(_step);

Future<void> _wait(WidgetTester tester, [int steps = 1]) async {
  for (var i = 0; i < steps; i++) {
    await tester.pump(_step);
    await tester.pump();
  }
}

/// Settling would let the van drive to the end, so this only waits a moment.
Future<void> _moment(WidgetTester tester) async {
  await tester.pump();
  await tester.pump(const Duration(milliseconds: 600));
}

Future<void> _openRide(WidgetTester tester) async {
  await tapText(tester, 'Ride now');
  await tapText(tester, 'Work');
  await tapText(tester, 'See prices');
}

void main() {
  setUp(() => SharedPreferences.setMockInitialValues({}));

  testWidgets('a ride from the request to the rating', (tester) async {
    await openApp(tester, pace: _pace);
    await logInDemo(tester);
    await _openRide(tester);
    await tapText(tester, 'Comfort van');
    await tapText(tester, 'Request');
    expect(find.text('Finding your driver'), findsOneWidget);

    await _wait(tester);
    expect(find.text('Mourad is on the way'), findsOneWidget);
    await tester.ensureVisible(find.text('Message'));
    await tester.tap(find.text('Message'));
    await _moment(tester);
    await tester.tap(find.text('Where are you?'));
    await _moment(tester);
    expect(find.text('Where are you?'), findsNWidgets(2));
    await tester.tapAt(const Offset(200, 5));
    await _moment(tester);

    await _wait(tester);
    expect(find.text('Mourad is here'), findsOneWidget);
    await _wait(tester);
    expect(find.text('On your way to Grande Poste'), findsOneWidget);
    expect(find.text('Cancel ride'), findsNothing);
    await _wait(tester);
    await tester.pumpAndSettle();
    expect(find.text("You've arrived"), findsOneWidget);
    await tapOn(tester, find.byTooltip('4 stars'));
    await tapText(tester, 'Send');
    expect(find.text('How was Mourad?'), findsNothing);
    expect(find.text('4 stars'), findsOneWidget);

    await tester.binding.handlePopRoute();
    await tester.pumpAndSettle();
    expect(find.bySemanticsLabel('3'), findsNothing);
    await openMenu(tester, 'Notifications');
    expect(
      find.text('You arrived at Grande Poste. Rate your ride.'),
      findsOneWidget,
    );
    expect(find.text('Mourad is waiting for you'), findsOneWidget);
  });

  testWidgets('the ride stays on Home and can be canceled', (tester) async {
    await openApp(tester, pace: _pace);
    await logInDemo(tester);
    await _openRide(tester);
    await tapText(tester, 'Request');
    await tester.binding.handlePopRoute();
    await tester.pumpAndSettle();
    await tapText(tester, 'Finding your driver');
    await tapText(tester, 'Cancel ride');
    await tester.tap(find.text('Cancel ride').last);
    await tester.pumpAndSettle();
    expect(find.text('Canceled'), findsOneWidget);
  });

  testWidgets('a promo code lowers the price, a wrong one says so', (
    tester,
  ) async {
    await openApp(tester);
    await logInDemo(tester);
    await _openRide(tester);
    final field = find.widgetWithText(TextField, 'Promo code');
    await scrollTo(tester, field);
    await tester.enterText(field, 'nope');
    await tapText(tester, 'Apply');
    expect(find.text("This code doesn't exist."), findsOneWidget);
    await tester.enterText(field, 'naql50');
    await tapText(tester, 'Apply');
    expect(find.text('NAQL50: 50 DA off'), findsOneWidget);
  });

  testWidgets('an empty wallet refuses the ride in words', (tester) async {
    await openApp(tester);
    await logInDemo(tester);
    await _openRide(tester);
    await tapText(tester, 'Comfort van');
    await tapText(tester, 'Wallet');
    await tapText(tester, 'Request');
    expect(find.textContaining("doesn't have enough"), findsOneWidget);
  });

  testWidgets('topping up the wallet', (tester) async {
    await openApp(tester);
    await logInDemo(tester);
    await openMenu(tester, 'Wallet');
    expect(find.text('1,200 DA'), findsOneWidget);
    await tapText(tester, 'Top up');
    expect(find.text('1,700 DA'), findsOneWidget);
  });

  testWidgets('saving and removing a place', (tester) async {
    await openApp(tester);
    await logInDemo(tester);
    await openMenu(tester, 'Saved places');
    await tapText(tester, 'Add a place');
    await tester.enterText(find.byType(TextField).last, 'Hyd');
    await tester.pumpAndSettle();
    await tester.tap(find.text('Hydra').last);
    await tester.pumpAndSettle();
    expect(find.text('Hydra'), findsOneWidget);
    await tapOn(tester, find.byTooltip('Remove Hydra'));
    expect(find.text('Hydra'), findsNothing);
  });

  testWidgets('a place chosen on the map', (tester) async {
    await openApp(tester);
    await logInDemo(tester);
    await tapText(tester, 'Ride now');
    await tapText(tester, 'Where to?');
    await tester.tap(find.text('Choose on the map'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Use this place'));
    await tester.pumpAndSettle();
    expect(find.textContaining('Near '), findsOneWidget);
    await tapText(tester, 'See prices');
    expect(find.text('Choose your ride'), findsNothing);
    for (final kind in ['Shared', 'Regular van', 'Comfort van']) {
      expect(find.text(kind), findsOneWidget);
    }
    expect(find.text('Taxi'), findsNothing);
  });

  testWidgets('a group trip: request, offers, accept, cancel', (tester) async {
    await openApp(tester, pace: _pace);
    await logInDemo(tester);
    await tapText(tester, 'Plan a group trip');
    for (final (index, name) in ['Boumerdès', 'Tizi Ouzou'].indexed) {
      await tapText(tester, index == 0 ? 'Pickup' : 'Destination');
      await tester.tap(find.text(name).last);
      await tester.pumpAndSettle();
    }
    await tapText(tester, 'Ask for prices');
    expect(find.text('Operators are preparing their prices.'), findsOneWidget);
    await _wait(tester, 3);
    await tapText(tester, 'Accept');
    expect(find.text('Accepted offer'), findsOneWidget);
    expect(find.text('Accept'), findsNothing);
    await tapText(tester, 'Cancel this trip');
    expect(find.text('Canceled'), findsOneWidget);
  });

  testWidgets('driving: apply, accept, wrong code, finish', (tester) async {
    await openApp(tester, pace: _pace);
    await logInDemo(tester);
    await openMenu(tester, 'Drive');
    await tapText(tester, 'Send my request');
    expect(find.text('Fill this in to continue.'), findsNWidgets(2));
    await type(tester, 'Van model', 'Renault Master');
    await type(tester, 'Plate number', '01234 120 35');
    await tapText(tester, 'Send my request');
    await _wait(tester, 2);
    await tapText(tester, 'Go online');
    await _wait(tester, 2);
    await tapText(tester, 'Accept');
    await tapText(tester, "I've arrived");
    final code = find.widgetWithText(TextField, 'Your code');
    await tester.ensureVisible(code);
    await tester.enterText(code, '0000');
    await tapText(tester, 'Start the ride');
    expect(find.text("That code doesn't match."), findsOneWidget);
    await tester.enterText(code, '2741');
    await tapText(tester, 'Start the ride');
    await tapText(tester, 'Finish the ride');
    expect(find.text('0 DA'), findsNothing);
  });

  testWidgets('help sends a report and the profile changes name', (
    tester,
  ) async {
    await openApp(tester);
    await logInDemo(tester);
    await openMenu(tester, 'Help');
    final report = find.widgetWithText(TextField, 'What happened?');
    await scrollTo(tester, report);
    await tapText(tester, 'Send');
    expect(find.text('Write at least 10 characters.'), findsOneWidget);
    await tester.enterText(report, 'The bus left early.');
    await tapText(tester, 'Send');
    expect(find.text('Report H-101 sent.'), findsOneWidget);
    await tester.binding.handlePopRoute();
    await tester.pumpAndSettle();

    await openMenu(tester, 'Profile');
    await tester.tap(find.byTooltip('Edit profile'));
    await tester.pumpAndSettle();
    await type(tester, 'What should we call you?', 'Lina');
    await tapText(tester, 'Save');
    expect(find.text('Lina'), findsWidgets);
  });

  testWidgets('a wide window shows two columns', (tester) async {
    await openApp(tester, size: const Size(1440, 900));
    await logInDemo(tester);
    final bus = tester.getTopLeft(find.text('Bus trip'));
    final history = tester.getTopLeft(find.text('Your past trips'));
    expect(history.dx, greaterThan(bus.dx + 300));
    await _openRide(tester);
    expect(tester.getSize(find.text('Request')).width, lessThan(560));
  });
}
