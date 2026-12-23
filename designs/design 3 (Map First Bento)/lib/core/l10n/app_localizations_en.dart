// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appTitle => 'NaqlPlus';

  @override
  String goodMorning(String name) {
    return 'Good morning, $name';
  }

  @override
  String goodAfternoon(String name) {
    return 'Good afternoon, $name';
  }

  @override
  String goodEvening(String name) {
    return 'Good evening, $name';
  }

  @override
  String get whereTo => 'Where to next?';

  @override
  String get switchToDark => 'Switch to dark mode';

  @override
  String get switchToLight => 'Switch to light mode';

  @override
  String get from => 'From';

  @override
  String get to => 'To';

  @override
  String get swapStops => 'Swap departure and destination';

  @override
  String get findTrip => 'Find a trip';

  @override
  String get yourNextTrip => 'Your next trip';

  @override
  String get seatBooked => 'Seat booked';

  @override
  String get leavingTomorrow => 'Leaving tomorrow';

  @override
  String get groupTitle => 'Go together';

  @override
  String get groupBody =>
      'A beach day, a wedding, a class trip. Tell us where and how many, and operators send you a price.';

  @override
  String get groupAction => 'Plan a group trip';

  @override
  String photoCredit(String place, String author) {
    return '$place. Photo: $author, CC BY-SA 4.0';
  }

  @override
  String get today => 'Today';

  @override
  String get tomorrow => 'Tomorrow';

  @override
  String price(int amount) {
    final intl.NumberFormat amountNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String amountString = amountNumberFormat.format(amount);

    return '$amountString DA';
  }

  @override
  String get perSeat => 'per seat';

  @override
  String seatsLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count seats left',
      one: '1 seat left',
      zero: 'Full',
    );
    return '$_temp0';
  }

  @override
  String duration(int minutes) {
    return '$minutes min';
  }

  @override
  String get approvedOperator => 'Approved operator';

  @override
  String vehicleSeats(String vehicle, int count) {
    return '$vehicle, $count seats';
  }

  @override
  String get paymentTitle => 'Pay in cash on board';

  @override
  String cancelRule(String time) {
    return 'Cancel for free before: $time';
  }

  @override
  String get bookSeat => 'Book a seat';

  @override
  String get tripFull => 'This trip is full';

  @override
  String routeMap(String from, String to) {
    return 'Map of the route from $from to $to';
  }

  @override
  String get notReadyYet => 'This part is not built yet.';

  @override
  String get loadFailed => 'We couldn\'t load the trips.';

  @override
  String get tripNotFound => 'This trip is no longer available.';

  @override
  String get tryAgain => 'Try again';

  @override
  String get seeTrip => 'See trip';

  @override
  String get showMap => 'Show map';

  @override
  String get showTicket => 'Show ticket';

  @override
  String get nextCard => 'Next trip';

  @override
  String cardPosition(int index, int total) {
    return '$index of $total';
  }
}
