import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:naqlplus/core/l10n/app_localizations.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'helpers.dart';

void main() {
  for (final (language, brightness) in [
    ('en', Brightness.light),
    ('en', Brightness.dark),
    ('fr', Brightness.light),
    ('ar', Brightness.light),
  ]) {
    testWidgets('fits a small phone with large text, $language $brightness', (
      tester,
    ) async {
      SharedPreferences.setMockInitialValues({'language': language});
      final l10n = lookupAppLocalizations(Locale(language));
      Future<void> back() async {
        await tester.binding.handlePopRoute();
        await tester.pumpAndSettle();
      }

      // Any overflow during these steps fails the test.
      await openApp(
        tester,
        size: const Size(320, 640),
        textScale: 1.6,
        brightness: brightness,
      );
      await tapText(tester, l10n.noAccount);
      await tapText(tester, l10n.createAccount);
      await tapText(tester, l10n.haveAccount);
      await tapText(tester, l10n.useDemo);
      await tapText(tester, l10n.letsGo);

      for (final page in [
        l10n.menuProfile,
        l10n.menuHistory,
        l10n.menuFavorites,
        l10n.menuFrequent,
        l10n.savedPlaces,
        l10n.wallet,
        l10n.notices,
        l10n.groups,
        l10n.drive,
        l10n.help,
      ]) {
        await tester.tap(find.byTooltip(l10n.openMenu));
        await tester.pumpAndSettle();
        await tester.ensureVisible(find.text(page));
        await tester.pumpAndSettle();
        await tester.tap(find.text(page));
        await tester.pumpAndSettle();
        await back();
      }

      await scrollTo(tester, find.text(l10n.groupAction));
      await tester.drag(find.byType(ListView), const Offset(0, 5000));
      await tester.pumpAndSettle();
      await tapText(tester, l10n.findTrip);
      await tapText(tester, l10n.chooseFrom);
      await tester.tapAt(const Offset(160, 5));
      await tester.pumpAndSettle();
      await tapText(tester, l10n.seeDepartures);
      await tapText(tester, '07:30');
      await tapText(tester, l10n.seeTrip);
      await tapOn(tester, find.byTooltip(l10n.morePlaces));
      await tapText(tester, l10n.bookPlaces(2));
      await tapText(tester, l10n.cancelBooking);
      await tester.tap(find.text(l10n.keepBooking));
      await tester.pumpAndSettle();
      await tapText(tester, l10n.previewTravel);
      await tapText(tester, l10n.demoNext);
      await tapText(tester, l10n.demoNext);
      await tapText(tester, l10n.finishTrip);
    });
  }
}
