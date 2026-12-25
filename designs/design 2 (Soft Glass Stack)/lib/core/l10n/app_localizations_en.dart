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
  String get travelHow => 'How do you want to travel?';

  @override
  String get travelBus => 'Community bus';

  @override
  String get travelBusBody => 'The cheapest seat, with local operators';

  @override
  String get travelRegular => 'NaqlPlus regular van';

  @override
  String get travelRegularBody => '15 seats, fewer passengers';

  @override
  String get travelComfort => 'NaqlPlus comfort van';

  @override
  String get travelComfortBody => '15 seats, newer and roomier';

  @override
  String priceFrom(int amount) {
    final intl.NumberFormat amountNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String amountString = amountNumberFormat.format(amount);

    return 'from $amountString DA';
  }

  @override
  String get seeDepartures => 'See departures';

  @override
  String departureCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count departures',
      one: '1 departure',
      zero: 'no departures',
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
    return 'Nothing leaves from $from to $to on this day. Try another day, stop or way to travel.';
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

  @override
  String get modeBus => 'Bus trip';

  @override
  String get modeRide => 'Ride now';

  @override
  String get rideWhere => 'Where to?';

  @override
  String get ridePrepare => 'Plan a ride';

  @override
  String get pickup => 'Pickup';

  @override
  String get destination => 'Destination';

  @override
  String get chooseDestination => 'Choose a place';

  @override
  String get addStop => 'Add a stop';

  @override
  String get extraStop => 'Stop on the way';

  @override
  String get removeStop => 'Remove the stop';

  @override
  String get onMap => 'Choose on the map';

  @override
  String get moveMap => 'Move the map under the pin.';

  @override
  String get useThisPlace => 'Use this place';

  @override
  String get leaveNow => 'Now';

  @override
  String get leaveLater => 'Later';

  @override
  String get seePrices => 'See prices';

  @override
  String get samePlace => 'Choose two different places.';

  @override
  String get tooSoon => 'Choose a time in the future.';

  @override
  String get zoomIn => 'Zoom in';

  @override
  String get zoomOut => 'Zoom out';

  @override
  String rideFacts(String km, int minutes) {
    return '$km km, about $minutes min';
  }

  @override
  String get kindComfort => 'Comfort van';

  @override
  String get kindRegular => 'Regular van';

  @override
  String get kindComfortBody => 'The whole van, newer, up to 15 people';

  @override
  String get kindRegularBody => 'The whole van, up to 15 people';

  @override
  String get payment => 'Payment';

  @override
  String get payCash => 'Cash';

  @override
  String get payWallet => 'Wallet';

  @override
  String get payCard => 'Edahabia';

  @override
  String get promo => 'Promo code';

  @override
  String get apply => 'Apply';

  @override
  String promoOn(String code, int amount) {
    final intl.NumberFormat amountNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String amountString = amountNumberFormat.format(amount);

    return '$code: $amountString DA off';
  }

  @override
  String get promoRemove => 'Remove the code';

  @override
  String get promoUnknown => 'This code doesn\'t exist.';

  @override
  String get promoUsed => 'You already used this code.';

  @override
  String get requestRide => 'Request';

  @override
  String get reserveRide => 'Reserve';

  @override
  String get noBalance =>
      'Your wallet doesn\'t have enough. Top it up or pay another way.';

  @override
  String get noCard => 'Add a card in your wallet first.';

  @override
  String get rideBusy => 'You already have a ride going on.';

  @override
  String get rideSearching => 'Finding your driver';

  @override
  String get rideSearchingBody => 'We\'re asking approved drivers nearby.';

  @override
  String rideOnWay(String name) {
    return '$name is on the way';
  }

  @override
  String rideOnWayBody(String place) {
    return 'Meet at $place.';
  }

  @override
  String rideHere(String name) {
    return '$name is here';
  }

  @override
  String get rideHereBody => 'Check the plate, then say your code.';

  @override
  String rideGoing(String place) {
    return 'On your way to $place';
  }

  @override
  String get rideGoingBody => 'Enjoy the ride.';

  @override
  String get rideDoneTitle => 'You\'ve arrived';

  @override
  String get ridePlanned => 'Ride reserved';

  @override
  String get ridePlannedBody => 'We look for a driver when it\'s time.';

  @override
  String get demoStartNow => 'Demo: start it now';

  @override
  String get rideCode => 'Your code';

  @override
  String get cancelRide => 'Cancel ride';

  @override
  String get cancelRideQuestion => 'Cancel this ride?';

  @override
  String get cancelRideBody => 'It\'s free until the ride starts.';

  @override
  String get rideStarted => 'The ride has already started.';

  @override
  String get rideNotFound => 'We couldn\'t find this ride.';

  @override
  String get rideDemoNote =>
      'Demo: the van follows a planned route, not a real position.';

  @override
  String get rideMap => 'Map of the ride';

  @override
  String get message => 'Message';

  @override
  String get share => 'Share';

  @override
  String get safety => 'Safety';

  @override
  String chatWith(String name) {
    return 'Message $name';
  }

  @override
  String get chatHint => 'Write a message';

  @override
  String get send => 'Send';

  @override
  String get chatEmpty => 'Tell your driver where you are.';

  @override
  String get quickComing => 'I\'m coming';

  @override
  String get quickWhere => 'Where are you?';

  @override
  String get quickWait => 'Please wait for me';

  @override
  String get replyOk => 'Alright.';

  @override
  String get replyTwo => 'I\'m there in two minutes.';

  @override
  String get replyHere => 'I\'m here, with the lights on.';

  @override
  String shareText(
    String from,
    String to,
    String driver,
    String car,
    String plate,
  ) {
    return 'I\'m riding with NaqlPlus from $from to $to. Driver: $driver, $car, plate $plate.';
  }

  @override
  String get shareCopied =>
      'Trip details copied. Paste them to someone you trust.';

  @override
  String get safetyBody => 'If you are in danger, call now.';

  @override
  String get police => 'Police';

  @override
  String get gendarmerie => 'Gendarmerie';

  @override
  String get civilProtection => 'Civil protection';

  @override
  String dialFailed(String number) {
    return 'Dial $number on your phone.';
  }

  @override
  String get safetyTips =>
      'Check the plate before you get in, sit in the back, and share your trip.';

  @override
  String rateTitle(String name) {
    return 'How was $name?';
  }

  @override
  String starsLabel(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count stars',
      one: '1 star',
    );
    return '$_temp0';
  }

  @override
  String get tip => 'Tip';

  @override
  String get noTip => 'No tip';

  @override
  String get sendRating => 'Send';

  @override
  String get thanks => 'Thank you for your rating.';

  @override
  String get receipt => 'Receipt';

  @override
  String get fare => 'Fare';

  @override
  String get discount => 'Discount';

  @override
  String get rideAgain => 'Ride again';

  @override
  String get yourRating => 'Your rating';

  @override
  String get segmentBuses => 'Buses';

  @override
  String get segmentRides => 'Rides';

  @override
  String get ridesEmpty => 'Your rides will appear here.';

  @override
  String get statusScheduled => 'Reserved';

  @override
  String get statusLive => 'Now';

  @override
  String get wallet => 'Wallet';

  @override
  String get balance => 'Balance';

  @override
  String get topUp => 'Top up';

  @override
  String topUpDone(int amount) {
    final intl.NumberFormat amountNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String amountString = amountNumberFormat.format(amount);

    return '$amountString DA added.';
  }

  @override
  String get demoCard => 'Demo Edahabia card';

  @override
  String get addDemoCard => 'Add a demo card';

  @override
  String get demoMoney => 'Demo money. No real card or payment is used.';

  @override
  String get movements => 'Movements';

  @override
  String get movementsEmpty => 'Nothing yet.';

  @override
  String get moveTopUp => 'Top-up';

  @override
  String moveRide(String place) {
    return 'Ride to $place';
  }

  @override
  String moveTip(String place) {
    return 'Tip for the ride to $place';
  }

  @override
  String get promoCodes => 'Promo codes to try';

  @override
  String get promoCodesBody =>
      'MARHABA takes 20% off, NAQL50 takes 50 DA off. Each works once.';

  @override
  String get savedPlaces => 'Saved places';

  @override
  String get savedPlacesBody => 'One tap away when you plan a ride.';

  @override
  String get placeHome => 'Home';

  @override
  String get placeWork => 'Work';

  @override
  String get placeOther => 'Other';

  @override
  String get notSet => 'Not set yet';

  @override
  String get addPlace => 'Add a place';

  @override
  String removePlace(String place) {
    return 'Remove $place';
  }

  @override
  String get notices => 'Notifications';

  @override
  String get noticesEmpty =>
      'Nothing new. Bookings, rides and offers will show here.';

  @override
  String unread(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count new',
      one: '1 new',
      zero: 'All read',
    );
    return '$_temp0';
  }

  @override
  String noticeDriverFound(String name) {
    return '$name is driving to you';
  }

  @override
  String noticeArrived(String name) {
    return '$name is waiting for you';
  }

  @override
  String noticeRideDone(String place) {
    return 'You arrived at $place. Rate your ride.';
  }

  @override
  String noticeRideCanceled(String place) {
    return 'Ride to $place canceled';
  }

  @override
  String noticeBooked(String place, String code) {
    return 'Bus to $place booked, code $code';
  }

  @override
  String noticeBusCanceled(String place) {
    return 'Bus to $place canceled';
  }

  @override
  String noticeOffer(String name, String place) {
    return '$name sent a price for $place';
  }

  @override
  String noticeAccepted(String place, String name) {
    return 'Group trip to $place confirmed with $name';
  }

  @override
  String get noticeApproved => 'You can now drive with NaqlPlus';

  @override
  String noticeHelp(String code) {
    return 'We received your report $code';
  }

  @override
  String get groups => 'Group trips';

  @override
  String get groupNew => 'New group trip';

  @override
  String get groupSend => 'Ask for prices';

  @override
  String get people => 'People';

  @override
  String peopleCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count people',
      one: '1 person',
    );
    return '$_temp0';
  }

  @override
  String get fewerPeople => 'Fewer people';

  @override
  String get morePeople => 'More people';

  @override
  String get pickTime => 'Time';

  @override
  String get pickDate => 'Day';

  @override
  String get groupsEmpty => 'No request yet.';

  @override
  String offersCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count offers',
      one: '1 offer',
      zero: 'Waiting for offers',
    );
    return '$_temp0';
  }

  @override
  String get offersWaiting => 'Operators are preparing their prices.';

  @override
  String get forGroup => 'for the whole group';

  @override
  String perPerson(int amount) {
    final intl.NumberFormat amountNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String amountString = amountNumberFormat.format(amount);

    return '$amountString DA per person';
  }

  @override
  String get acceptOffer => 'Accept';

  @override
  String get offerAccepted => 'Accepted offer';

  @override
  String get cancelRequest => 'Cancel this trip';

  @override
  String get groupTooLate =>
      'Group trips can\'t be canceled less than 48 hours before.';

  @override
  String get drive => 'Drive';

  @override
  String get driveTitle => 'Drive with NaqlPlus';

  @override
  String get driveBody =>
      'Tell us about your van. An administrator checks every driver.';

  @override
  String get vanModel => 'Van model';

  @override
  String get plate => 'Plate number';

  @override
  String get applyDrive => 'Send my request';

  @override
  String get drivePending => 'Checking your request';

  @override
  String get drivePendingBody => 'In the demo this takes a few seconds.';

  @override
  String get offline => 'You\'re offline';

  @override
  String get online => 'You\'re online';

  @override
  String get offlineBody => 'Go online to receive rides.';

  @override
  String get onlineBody => 'Waiting for a passenger nearby.';

  @override
  String get goOnline => 'Go online';

  @override
  String get goOffline => 'Go offline';

  @override
  String get earnedToday => 'Earned today';

  @override
  String get youEarn => 'You earn';

  @override
  String get newRide => 'New ride request';

  @override
  String get accept => 'Accept';

  @override
  String get decline => 'Decline';

  @override
  String jobPickup(String name) {
    return 'Pick up $name';
  }

  @override
  String get jobArrived => 'I\'ve arrived';

  @override
  String jobPin(String name) {
    return 'Ask $name for the code';
  }

  @override
  String jobPinDemo(String pin) {
    return 'Demo: the passenger says $pin.';
  }

  @override
  String get wrongPin => 'That code doesn\'t match.';

  @override
  String get jobStart => 'Start the ride';

  @override
  String jobRiding(String place) {
    return 'Drive to $place';
  }

  @override
  String get jobFinish => 'Finish the ride';

  @override
  String get driveOff => 'Approved drivers only';

  @override
  String get help => 'Help';

  @override
  String get helpBody => 'Answers first, a person if you need one.';

  @override
  String get q1 => 'How do I cancel?';

  @override
  String get a1 =>
      'Open your booking or ride and tap Cancel. A bus is free to cancel until 2 hours before, a ride until it starts, a group trip until 48 hours before.';

  @override
  String get q2 => 'How do I pay?';

  @override
  String get a2 =>
      'Bus and van seats are paid in cash on board. Rides can be paid in cash, from your wallet or with your card.';

  @override
  String get q3 => 'Who are the drivers?';

  @override
  String get a3 =>
      'Every driver and operator is checked by an administrator before their first trip.';

  @override
  String get q4 => 'What is the code for?';

  @override
  String get a4 =>
      'Say it to your driver before leaving. It makes sure you are in the right van.';

  @override
  String get reportTitle => 'Report a problem';

  @override
  String get reportField => 'What happened?';

  @override
  String get reportShort => 'Write at least 10 characters.';

  @override
  String reportSent(String code) {
    return 'Report $code sent.';
  }

  @override
  String get editProfile => 'Edit profile';

  @override
  String get save => 'Save';

  @override
  String get saved => 'Saved.';

  @override
  String moveRefund(String place) {
    return 'Refund, ride to $place';
  }

  @override
  String get groupDetail => 'Offers from operators';

  @override
  String get helpShort => 'Questions and problems';

  @override
  String placesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count places',
      one: '1 place',
      zero: 'None yet',
    );
    return '$_temp0';
  }
}
