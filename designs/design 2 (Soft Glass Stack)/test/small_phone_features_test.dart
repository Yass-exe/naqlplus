import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:naqlplus/core/l10n/app_localizations.dart';
import 'package:naqlplus/data/fake/demo_pace.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'helpers.dart';

void main() {
  for (final (language, brightness) in [
    ('en', Brightness.light),
    ('en', Brightness.dark),
    ('fr', Brightness.light),
    ('ar', Brightness.light),
  ]) {
    testWidgets('new features fit too, $language $brightness', (tester) async {
      SharedPreferences.setMockInitialValues({'language': language});
      final l10n = lookupAppLocalizations(Locale(language));
      const step = Duration(seconds: 10);
      Future<void> wait(int steps) async {
        for (var i = 0; i < steps; i++) {
          await tester.pump(step);
          await tester.pump();
        }
      }

      Future<void> back() async {
        await tester.binding.handlePopRoute();
        await tester.pumpAndSettle();
      }

      await openApp(
        tester,
        size: const Size(320, 640),
        textScale: 1.6,
        brightness: brightness,
        pace: const DemoPace.all(step),
      );
      await tapText(tester, l10n.useDemo);
      await tapText(tester, l10n.letsGo);

      await tapText(tester, l10n.modeRide);
      await tapText(tester, l10n.rideWhere);
      await tester.ensureVisible(find.text(l10n.onMap));
      await tester.pump();
      await tester.tap(find.text(l10n.onMap));
      await tester.pumpAndSettle();
      await tester.tap(find.text(l10n.useThisPlace));
      await tester.pumpAndSettle();
      await tapText(tester, l10n.addStop);
      await tester.ensureVisible(find.text(l10n.placeWork));
      await tester.pump();
      await tester.tap(find.text(l10n.placeWork));
      await tester.pumpAndSettle();
      await tapText(tester, l10n.seePrices);
      await tapText(tester, l10n.kindComfort);
      await tapText(tester, l10n.payCard);
      await tapText(tester, l10n.requestRide);
      await tester.ensureVisible(find.text(l10n.cancelRide));
      await wait(1);
      await tester.ensureVisible(find.text(l10n.safety));
      await tester.ensureVisible(find.text(l10n.safety));
      await tester.pump();
      await tester.tap(find.text(l10n.safety));
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 600));
      await tester.tapAt(const Offset(160, 5));
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 600));
      await tester.ensureVisible(find.text(l10n.message));
      await tester.pump();
      await tester.tap(find.text(l10n.message));
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 600));
      await tester.tapAt(const Offset(160, 5));
      await wait(4);
      await tester.pumpAndSettle();
      await tapOn(tester, find.byTooltip(l10n.starsLabel(5)));
      await tapText(tester, l10n.sendRating);
      await back();

      Future<void> open(String page) async {
        await tester.drag(find.byType(ListView), const Offset(0, 5000));
        await tester.pumpAndSettle();
        await tester.tap(find.byTooltip(l10n.openMenu));
        await tester.pumpAndSettle();
        await tester.ensureVisible(find.text(page));
        await tester.pumpAndSettle();
        await tester.tap(find.text(page));
        await tester.pumpAndSettle();
      }

      await open(l10n.notices);
      await back();
      await open(l10n.groups);
      await tapText(tester, l10n.groupNew);
      for (final label in [l10n.pickup, l10n.destination]) {
        await tapText(tester, label);
        final rows = find.descendant(
          of: find.byType(BottomSheet),
          matching: find.byType(ListTile),
        );
        await tester.tap(label == l10n.pickup ? rows.first : rows.at(1));
        await tester.pumpAndSettle();
      }
      await tapText(tester, l10n.groupSend);
      await wait(3);
      await tapText(tester, l10n.acceptOffer);
      await back();
      await back();

      await open(l10n.drive);
      await tester.enterText(find.byType(TextFormField).first, 'Clio');
      await tester.enterText(find.byType(TextFormField).last, '01234 120 35');
      await tapText(tester, l10n.applyDrive);
      await wait(2);
      await tapText(tester, l10n.goOnline);
      await wait(2);
      await tapText(tester, l10n.accept);
      await tapText(tester, l10n.jobArrived);
      await tester.enterText(find.byType(TextField), '2741');
      await tapText(tester, l10n.jobStart);
      await tapText(tester, l10n.jobFinish);
      await back();
      await open(l10n.menuProfile);
      await tester.tap(find.byTooltip(l10n.editProfile));
      await tester.pumpAndSettle();
    });
  }
}
