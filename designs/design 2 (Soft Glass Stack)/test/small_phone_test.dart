import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'helpers.dart';

void main() {
  setUp(() => SharedPreferences.setMockInitialValues({}));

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
      await tapText(tester, 'New here? Create an account');
      await tapText(tester, 'Create account');
      await tapText(tester, 'Already have an account? Log in');
      await logInDemo(tester);
      await tester.tap(find.byTooltip('Open profile'));
      await tester.pumpAndSettle();
      await tester.tap(find.byTooltip('Close profile'));
      await tester.pumpAndSettle();
      await scrollTo(tester, find.text('Plan a group trip'));
      await tester.drag(find.byType(ListView), const Offset(0, 5000));
      await tester.pumpAndSettle();
      await tapText(tester, 'Find a trip');
      await tapText(tester, 'Leaving from');
      await tester.tapAt(const Offset(160, 5));
      await tester.pumpAndSettle();
      await tapText(tester, 'See buses');
      await tapText(tester, '07:30');
      await tapText(tester, 'See trip');
      await tapOn(tester, find.byTooltip('One place more'));
      await tapText(tester, 'Book 2 seats');
      await tapText(tester, 'Cancel booking');
      await tester.tap(find.text('Keep it'));
      await tester.pumpAndSettle();
      await tapText(tester, 'Preview travel day');
      await tapText(tester, 'Demo: next step');
      await tapText(tester, 'Demo: next step');
      await tapText(tester, 'Finish trip');
    });
  }
}
