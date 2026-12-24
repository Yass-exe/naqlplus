import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';

import 'l10n/app_localizations.dart';

extension AppFormatting on BuildContext {
  AppLocalizations get l10n => AppLocalizations.of(this);

  String formatTime(DateTime time) =>
      DateFormat.Hm(l10n.localeName).format(time);

  /// "Today", "Tomorrow", or a date such as "Thu 24 Dec".
  String formatDay(DateTime day) {
    final now = DateTime.now();
    final days = DateTime.utc(
      day.year,
      day.month,
      day.day,
    ).difference(DateTime.utc(now.year, now.month, now.day)).inDays;
    return switch (days) {
      0 => l10n.today,
      1 => l10n.tomorrow,
      _ => DateFormat('EEE d MMM', l10n.localeName).format(day),
    };
  }

  void showMessage(String message) => ScaffoldMessenger.of(this)
    ..hideCurrentSnackBar()
    ..showSnackBar(SnackBar(content: Text(message)));

  void showNotReady() => showMessage(l10n.notReadyYet);
}
