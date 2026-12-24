import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';

import '../data/models/stop.dart';
import '../data/models/trip.dart';
import 'l10n/app_localizations.dart';

extension AppFormatting on BuildContext {
  AppLocalizations get l10n => AppLocalizations.of(this);

  /// Between two facts on one line. Arabic has its own comma.
  String get comma => l10n.localeName == 'ar' ? '، ' : ', ';

  String stopName(Stop stop) => stop.nameIn(l10n.localeName);

  /// Such as "Boumerdès – Tizi Ouzou". Never breaks a line inside a name.
  String routeName(Stop from, Stop to) => [
    from,
    to,
  ].map((stop) => stopName(stop).replaceAll(' ', '\u00a0')).join(' – ');

  String vehicleName(Trip trip) => switch (trip.vehicle) {
    'Minibus' => l10n.minibus,
    'Coach' => l10n.coach,
    final other => other,
  };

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
