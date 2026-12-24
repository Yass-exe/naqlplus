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
  String get seatBooked => 'Seat booked';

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
  String get perSeat => 'Per seat';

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
  String get logIn => 'Log in';

  @override
  String get logInTitle => 'Welcome to NaqlPlus';

  @override
  String get logInBody => 'Log in to find your next trip.';

  @override
  String get loginField => 'Phone or username';

  @override
  String get password => 'Password';

  @override
  String get showPassword => 'Show password';

  @override
  String get hidePassword => 'Hide password';

  @override
  String get useDemo => 'Try the demo account';

  @override
  String get noAccount => 'New here? Create an account';

  @override
  String get haveAccount => 'Already have an account? Log in';

  @override
  String get createAccount => 'Create account';

  @override
  String welcomeName(String name) {
    return 'Welcome, $name';
  }

  @override
  String get yourNameHere => 'your name';

  @override
  String get nameField => 'What should we call you?';

  @override
  String get usernameField => 'Username';

  @override
  String get phoneField => 'Phone number';

  @override
  String get phoneHint => '0550 12 34 56';

  @override
  String get passwordHelp => 'At least 8 characters';

  @override
  String get errorRequired => 'Fill this in to continue.';

  @override
  String get errorName => 'Use between 2 and 24 characters.';

  @override
  String get errorUsername =>
      'Use 3 to 20 letters, numbers, dots or underscores.';

  @override
  String get errorPhone => 'Enter 10 digits starting with 05, 06 or 07.';

  @override
  String get errorPassword => 'Use at least 8 characters.';

  @override
  String get errorWrongLogin => 'That login and password don\'t match.';

  @override
  String get errorUsernameTaken => 'This username is taken. Try another one.';

  @override
  String get errorPhoneTaken => 'This phone number already has an account.';

  @override
  String get errorGeneral => 'Something went wrong. Try again.';

  @override
  String get welcomeBody => 'Your next seat is a few taps away.';

  @override
  String get letsGo => 'Let\'s go';

  @override
  String get logOut => 'Log out';

  @override
  String get history => 'Your past trips';

  @override
  String get historyEmpty => 'Your trips will appear here after you travel.';

  @override
  String get showAll => 'Show all';

  @override
  String get completed => 'Completed';

  @override
  String get canceled => 'Canceled';

  @override
  String get chooseFrom => 'Leaving from';

  @override
  String get chooseTo => 'Going to';

  @override
  String get findPlace => 'Find a place';

  @override
  String get noPlace => 'No stop with that name.';

  @override
  String get when => 'When';

  @override
  String get otherDay => 'Other day';

  @override
  String get seeBuses => 'See buses';

  @override
  String busCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count buses',
      one: '1 bus',
      zero: 'no buses',
    );
    return '$_temp0';
  }

  @override
  String get sortTime => 'Time';

  @override
  String get sortPrice => 'Price';

  @override
  String get noTripsTitle => 'No trips this time';

  @override
  String noTripsBody(String from, String to) {
    return 'No bus goes from $from to $to on this day. Try another day or another stop.';
  }

  @override
  String get changeSearch => 'Change my search';

  @override
  String get places => 'Places';

  @override
  String get fewerPlaces => 'One place less';

  @override
  String get morePlaces => 'One place more';

  @override
  String placeCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count places',
      one: '1 place',
    );
    return '$_temp0';
  }

  @override
  String get total => 'Total';

  @override
  String get freeCancelOver => 'Free cancellation has ended for this trip.';

  @override
  String bookPlaces(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Book $count seats',
      one: 'Book 1 seat',
    );
    return '$_temp0';
  }

  @override
  String get seatsGone => 'Someone just took those seats. Check what is left.';

  @override
  String bookedTitle(String name) {
    return 'You\'re booked, $name';
  }

  @override
  String get bookingTitle => 'Your booking';

  @override
  String get showCode => 'Show this code to the driver';

  @override
  String get seeBooking => 'See booking';

  @override
  String get backHome => 'Back to home';

  @override
  String get cancelBooking => 'Cancel booking';

  @override
  String get cancelQuestion => 'Cancel this booking?';

  @override
  String get cancelExplain => 'Your seats go back on sale. It\'s free.';

  @override
  String get keepBooking => 'Keep it';

  @override
  String get bookingCanceled => 'Booking canceled.';

  @override
  String get tooLate => 'It\'s too late to cancel this trip.';

  @override
  String get bookingNotFound => 'We couldn\'t find this booking.';

  @override
  String get travelAgain => 'Travel this route again';

  @override
  String get previewTravel => 'Preview travel day';

  @override
  String get stageBoarding => 'Time to board';

  @override
  String stageBoardingBody(String vehicle, String place, String time) {
    return 'Your $vehicle leaves $place at $time.';
  }

  @override
  String get stageOnWay => 'On the way';

  @override
  String stageOnWayBody(String place, String time) {
    return 'You arrive in $place around $time.';
  }

  @override
  String get stageArrived => 'You\'ve arrived';

  @override
  String stageArrivedBody(String place) {
    return 'Welcome to $place.';
  }

  @override
  String get stepBoard => 'Board';

  @override
  String get stepRide => 'Ride';

  @override
  String get stepArrive => 'Arrive';

  @override
  String get demoNext => 'Demo: next step';

  @override
  String get demoNote =>
      'This is a demo. It follows the timetable, not the live position of the bus.';

  @override
  String get finishTrip => 'Finish trip';

  @override
  String payDriver(int amount) {
    final intl.NumberFormat amountNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String amountString = amountNumberFormat.format(amount);

    return '$amountString DA in cash';
  }

  @override
  String get travelMap => 'Map of the routes you have traveled';

  @override
  String get travelEmpty =>
      'Every route you travel will be\ndrawn on this map.';

  @override
  String travelTrips(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count trips',
      one: '1 trip',
    );
    return '$_temp0';
  }

  @override
  String travelTowns(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count towns',
      one: '1 town',
    );
    return '$_temp0';
  }

  @override
  String travelSummary(String trips, String towns, int hours, int minutes) {
    return '$trips between $towns\n$hours h $minutes min on the road';
  }

  @override
  String get nextTrip => 'Your next trip';

  @override
  String get noNextTrip => 'Nothing booked yet';

  @override
  String get openMenu => 'Open menu';

  @override
  String get closeMenu => 'Close menu';

  @override
  String get menuProfile => 'Profile';

  @override
  String get menuHistory => 'History';

  @override
  String get menuFavorites => 'Favorite buses';

  @override
  String get menuFrequent => 'Frequent destinations';

  @override
  String get language => 'Language';

  @override
  String savedCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count saved',
      zero: 'None saved yet',
    );
    return '$_temp0';
  }

  @override
  String mostly(String place) {
    return 'Mostly $place';
  }

  @override
  String get noTravelYet => 'No trips yet';

  @override
  String get favoritesEmptyTitle => 'No favorite buses yet';

  @override
  String get favoritesEmptyBody =>
      'Tap the heart on a trip to find that bus again here.';

  @override
  String get favoritesBody => 'The next departure of each bus you saved.';

  @override
  String get addFavorite => 'Save this bus';

  @override
  String get removeFavorite => 'Remove this bus from favorites';

  @override
  String get frequentBody => 'Choose a place and pick your day.';

  @override
  String get frequentEmpty => 'The places you travel to most will appear here.';

  @override
  String frequentDetail(String trips, String place) {
    return '$trips, last time from $place';
  }

  @override
  String get minibus => 'Minibus';

  @override
  String get coach => 'Coach';
}
