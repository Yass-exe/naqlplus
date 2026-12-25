import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:material_ui/material_ui.dart' show GlobalMaterialLocalizations;
import 'package:intl/intl.dart' as intl;

import 'app_localizations_ar.dart';
import 'app_localizations_en.dart';
import 'app_localizations_fr.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegates.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        ...GlobalMaterialLocalizations.delegates,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('en'),
    Locale('ar'),
    Locale('fr'),
  ];

  /// No description provided for @appTitle.
  ///
  /// In en, this message translates to:
  /// **'NaqlPlus'**
  String get appTitle;

  /// No description provided for @goodMorning.
  ///
  /// In en, this message translates to:
  /// **'Good morning, {name}'**
  String goodMorning(String name);

  /// No description provided for @goodAfternoon.
  ///
  /// In en, this message translates to:
  /// **'Good afternoon, {name}'**
  String goodAfternoon(String name);

  /// No description provided for @goodEvening.
  ///
  /// In en, this message translates to:
  /// **'Good evening, {name}'**
  String goodEvening(String name);

  /// No description provided for @whereTo.
  ///
  /// In en, this message translates to:
  /// **'Where to next?'**
  String get whereTo;

  /// No description provided for @switchToDark.
  ///
  /// In en, this message translates to:
  /// **'Switch to dark mode'**
  String get switchToDark;

  /// No description provided for @switchToLight.
  ///
  /// In en, this message translates to:
  /// **'Switch to light mode'**
  String get switchToLight;

  /// No description provided for @from.
  ///
  /// In en, this message translates to:
  /// **'From'**
  String get from;

  /// No description provided for @to.
  ///
  /// In en, this message translates to:
  /// **'To'**
  String get to;

  /// No description provided for @swapStops.
  ///
  /// In en, this message translates to:
  /// **'Swap departure and destination'**
  String get swapStops;

  /// No description provided for @findTrip.
  ///
  /// In en, this message translates to:
  /// **'Find a trip'**
  String get findTrip;

  /// No description provided for @seatBooked.
  ///
  /// In en, this message translates to:
  /// **'Seat booked'**
  String get seatBooked;

  /// No description provided for @groupTitle.
  ///
  /// In en, this message translates to:
  /// **'Go together'**
  String get groupTitle;

  /// No description provided for @groupBody.
  ///
  /// In en, this message translates to:
  /// **'A beach day, a wedding, a class trip. Tell us where and how many, and operators send you a price.'**
  String get groupBody;

  /// No description provided for @groupAction.
  ///
  /// In en, this message translates to:
  /// **'Plan a group trip'**
  String get groupAction;

  /// No description provided for @photoCredit.
  ///
  /// In en, this message translates to:
  /// **'{place}. Photo: {author}, CC BY-SA 4.0'**
  String photoCredit(String place, String author);

  /// No description provided for @today.
  ///
  /// In en, this message translates to:
  /// **'Today'**
  String get today;

  /// No description provided for @tomorrow.
  ///
  /// In en, this message translates to:
  /// **'Tomorrow'**
  String get tomorrow;

  /// No description provided for @price.
  ///
  /// In en, this message translates to:
  /// **'{amount} DA'**
  String price(int amount);

  /// No description provided for @perSeat.
  ///
  /// In en, this message translates to:
  /// **'Per seat'**
  String get perSeat;

  /// No description provided for @seatsLeft.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =0{Full} =1{1 seat left} other{{count} seats left}}'**
  String seatsLeft(int count);

  /// No description provided for @duration.
  ///
  /// In en, this message translates to:
  /// **'{minutes} min'**
  String duration(int minutes);

  /// No description provided for @approvedOperator.
  ///
  /// In en, this message translates to:
  /// **'Approved operator'**
  String get approvedOperator;

  /// No description provided for @vehicleSeats.
  ///
  /// In en, this message translates to:
  /// **'{vehicle}, {count} seats'**
  String vehicleSeats(String vehicle, int count);

  /// No description provided for @paymentTitle.
  ///
  /// In en, this message translates to:
  /// **'Pay in cash on board'**
  String get paymentTitle;

  /// No description provided for @cancelRule.
  ///
  /// In en, this message translates to:
  /// **'Cancel for free before: {time}'**
  String cancelRule(String time);

  /// No description provided for @tripFull.
  ///
  /// In en, this message translates to:
  /// **'This trip is full'**
  String get tripFull;

  /// No description provided for @routeMap.
  ///
  /// In en, this message translates to:
  /// **'Map of the route from {from} to {to}'**
  String routeMap(String from, String to);

  /// No description provided for @loadFailed.
  ///
  /// In en, this message translates to:
  /// **'We couldn\'t load the trips.'**
  String get loadFailed;

  /// No description provided for @tripNotFound.
  ///
  /// In en, this message translates to:
  /// **'This trip is no longer available.'**
  String get tripNotFound;

  /// No description provided for @tryAgain.
  ///
  /// In en, this message translates to:
  /// **'Try again'**
  String get tryAgain;

  /// No description provided for @seeTrip.
  ///
  /// In en, this message translates to:
  /// **'See trip'**
  String get seeTrip;

  /// No description provided for @logIn.
  ///
  /// In en, this message translates to:
  /// **'Log in'**
  String get logIn;

  /// No description provided for @logInTitle.
  ///
  /// In en, this message translates to:
  /// **'Welcome to NaqlPlus'**
  String get logInTitle;

  /// No description provided for @logInBody.
  ///
  /// In en, this message translates to:
  /// **'Log in to find your next trip.'**
  String get logInBody;

  /// No description provided for @loginField.
  ///
  /// In en, this message translates to:
  /// **'Phone or username'**
  String get loginField;

  /// No description provided for @password.
  ///
  /// In en, this message translates to:
  /// **'Password'**
  String get password;

  /// No description provided for @showPassword.
  ///
  /// In en, this message translates to:
  /// **'Show password'**
  String get showPassword;

  /// No description provided for @hidePassword.
  ///
  /// In en, this message translates to:
  /// **'Hide password'**
  String get hidePassword;

  /// No description provided for @useDemo.
  ///
  /// In en, this message translates to:
  /// **'Try the demo account'**
  String get useDemo;

  /// No description provided for @noAccount.
  ///
  /// In en, this message translates to:
  /// **'New here? Create an account'**
  String get noAccount;

  /// No description provided for @haveAccount.
  ///
  /// In en, this message translates to:
  /// **'Already have an account? Log in'**
  String get haveAccount;

  /// No description provided for @createAccount.
  ///
  /// In en, this message translates to:
  /// **'Create account'**
  String get createAccount;

  /// No description provided for @welcomeName.
  ///
  /// In en, this message translates to:
  /// **'Welcome, {name}'**
  String welcomeName(String name);

  /// No description provided for @yourNameHere.
  ///
  /// In en, this message translates to:
  /// **'your name'**
  String get yourNameHere;

  /// No description provided for @nameField.
  ///
  /// In en, this message translates to:
  /// **'What should we call you?'**
  String get nameField;

  /// No description provided for @usernameField.
  ///
  /// In en, this message translates to:
  /// **'Username'**
  String get usernameField;

  /// No description provided for @phoneField.
  ///
  /// In en, this message translates to:
  /// **'Phone number'**
  String get phoneField;

  /// No description provided for @phoneHint.
  ///
  /// In en, this message translates to:
  /// **'0550 12 34 56'**
  String get phoneHint;

  /// No description provided for @passwordHelp.
  ///
  /// In en, this message translates to:
  /// **'At least 8 characters'**
  String get passwordHelp;

  /// No description provided for @errorRequired.
  ///
  /// In en, this message translates to:
  /// **'Fill this in to continue.'**
  String get errorRequired;

  /// No description provided for @errorName.
  ///
  /// In en, this message translates to:
  /// **'Use between 2 and 24 characters.'**
  String get errorName;

  /// No description provided for @errorUsername.
  ///
  /// In en, this message translates to:
  /// **'Use 3 to 20 letters, numbers, dots or underscores.'**
  String get errorUsername;

  /// No description provided for @errorPhone.
  ///
  /// In en, this message translates to:
  /// **'Enter 10 digits starting with 05, 06 or 07.'**
  String get errorPhone;

  /// No description provided for @errorPassword.
  ///
  /// In en, this message translates to:
  /// **'Use at least 8 characters.'**
  String get errorPassword;

  /// No description provided for @errorWrongLogin.
  ///
  /// In en, this message translates to:
  /// **'That login and password don\'t match.'**
  String get errorWrongLogin;

  /// No description provided for @errorUsernameTaken.
  ///
  /// In en, this message translates to:
  /// **'This username is taken. Try another one.'**
  String get errorUsernameTaken;

  /// No description provided for @errorPhoneTaken.
  ///
  /// In en, this message translates to:
  /// **'This phone number already has an account.'**
  String get errorPhoneTaken;

  /// No description provided for @errorGeneral.
  ///
  /// In en, this message translates to:
  /// **'Something went wrong. Try again.'**
  String get errorGeneral;

  /// No description provided for @welcomeBody.
  ///
  /// In en, this message translates to:
  /// **'Your next seat is a few taps away.'**
  String get welcomeBody;

  /// No description provided for @letsGo.
  ///
  /// In en, this message translates to:
  /// **'Let\'s go'**
  String get letsGo;

  /// No description provided for @logOut.
  ///
  /// In en, this message translates to:
  /// **'Log out'**
  String get logOut;

  /// No description provided for @history.
  ///
  /// In en, this message translates to:
  /// **'Your past trips'**
  String get history;

  /// No description provided for @historyEmpty.
  ///
  /// In en, this message translates to:
  /// **'Your trips will appear here after you travel.'**
  String get historyEmpty;

  /// No description provided for @showAll.
  ///
  /// In en, this message translates to:
  /// **'Show all'**
  String get showAll;

  /// No description provided for @completed.
  ///
  /// In en, this message translates to:
  /// **'Completed'**
  String get completed;

  /// No description provided for @canceled.
  ///
  /// In en, this message translates to:
  /// **'Canceled'**
  String get canceled;

  /// No description provided for @chooseFrom.
  ///
  /// In en, this message translates to:
  /// **'Leaving from'**
  String get chooseFrom;

  /// No description provided for @chooseTo.
  ///
  /// In en, this message translates to:
  /// **'Going to'**
  String get chooseTo;

  /// No description provided for @findPlace.
  ///
  /// In en, this message translates to:
  /// **'Find a place'**
  String get findPlace;

  /// No description provided for @noPlace.
  ///
  /// In en, this message translates to:
  /// **'No stop with that name.'**
  String get noPlace;

  /// No description provided for @when.
  ///
  /// In en, this message translates to:
  /// **'When'**
  String get when;

  /// No description provided for @otherDay.
  ///
  /// In en, this message translates to:
  /// **'Other day'**
  String get otherDay;

  /// No description provided for @travelHow.
  ///
  /// In en, this message translates to:
  /// **'How do you want to travel?'**
  String get travelHow;

  /// No description provided for @travelBus.
  ///
  /// In en, this message translates to:
  /// **'Community bus'**
  String get travelBus;

  /// No description provided for @travelBusBody.
  ///
  /// In en, this message translates to:
  /// **'The cheapest seat, with local operators'**
  String get travelBusBody;

  /// No description provided for @travelRegular.
  ///
  /// In en, this message translates to:
  /// **'NaqlPlus regular van'**
  String get travelRegular;

  /// No description provided for @travelRegularBody.
  ///
  /// In en, this message translates to:
  /// **'15 seats, fewer passengers'**
  String get travelRegularBody;

  /// No description provided for @travelComfort.
  ///
  /// In en, this message translates to:
  /// **'NaqlPlus comfort van'**
  String get travelComfort;

  /// No description provided for @travelComfortBody.
  ///
  /// In en, this message translates to:
  /// **'15 seats, newer and roomier'**
  String get travelComfortBody;

  /// No description provided for @priceFrom.
  ///
  /// In en, this message translates to:
  /// **'from {amount} DA'**
  String priceFrom(int amount);

  /// No description provided for @seeDepartures.
  ///
  /// In en, this message translates to:
  /// **'See departures'**
  String get seeDepartures;

  /// No description provided for @departureCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =0{no departures} =1{1 departure} other{{count} departures}}'**
  String departureCount(int count);

  /// No description provided for @sortTime.
  ///
  /// In en, this message translates to:
  /// **'Time'**
  String get sortTime;

  /// No description provided for @sortPrice.
  ///
  /// In en, this message translates to:
  /// **'Price'**
  String get sortPrice;

  /// No description provided for @noTripsTitle.
  ///
  /// In en, this message translates to:
  /// **'No trips this time'**
  String get noTripsTitle;

  /// No description provided for @noTripsBody.
  ///
  /// In en, this message translates to:
  /// **'Nothing leaves from {from} to {to} on this day. Try another day, stop or way to travel.'**
  String noTripsBody(String from, String to);

  /// No description provided for @changeSearch.
  ///
  /// In en, this message translates to:
  /// **'Change my search'**
  String get changeSearch;

  /// No description provided for @places.
  ///
  /// In en, this message translates to:
  /// **'Places'**
  String get places;

  /// No description provided for @fewerPlaces.
  ///
  /// In en, this message translates to:
  /// **'One place less'**
  String get fewerPlaces;

  /// No description provided for @morePlaces.
  ///
  /// In en, this message translates to:
  /// **'One place more'**
  String get morePlaces;

  /// No description provided for @placeCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 place} other{{count} places}}'**
  String placeCount(int count);

  /// No description provided for @total.
  ///
  /// In en, this message translates to:
  /// **'Total'**
  String get total;

  /// No description provided for @freeCancelOver.
  ///
  /// In en, this message translates to:
  /// **'Free cancellation has ended for this trip.'**
  String get freeCancelOver;

  /// No description provided for @bookPlaces.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{Book 1 seat} other{Book {count} seats}}'**
  String bookPlaces(int count);

  /// No description provided for @seatsGone.
  ///
  /// In en, this message translates to:
  /// **'Someone just took those seats. Check what is left.'**
  String get seatsGone;

  /// No description provided for @bookedTitle.
  ///
  /// In en, this message translates to:
  /// **'You\'re booked, {name}'**
  String bookedTitle(String name);

  /// No description provided for @bookingTitle.
  ///
  /// In en, this message translates to:
  /// **'Your booking'**
  String get bookingTitle;

  /// No description provided for @showCode.
  ///
  /// In en, this message translates to:
  /// **'Show this code to the driver'**
  String get showCode;

  /// No description provided for @seeBooking.
  ///
  /// In en, this message translates to:
  /// **'See booking'**
  String get seeBooking;

  /// No description provided for @backHome.
  ///
  /// In en, this message translates to:
  /// **'Back to home'**
  String get backHome;

  /// No description provided for @cancelBooking.
  ///
  /// In en, this message translates to:
  /// **'Cancel booking'**
  String get cancelBooking;

  /// No description provided for @cancelQuestion.
  ///
  /// In en, this message translates to:
  /// **'Cancel this booking?'**
  String get cancelQuestion;

  /// No description provided for @cancelExplain.
  ///
  /// In en, this message translates to:
  /// **'Your seats go back on sale. It\'s free.'**
  String get cancelExplain;

  /// No description provided for @keepBooking.
  ///
  /// In en, this message translates to:
  /// **'Keep it'**
  String get keepBooking;

  /// No description provided for @bookingCanceled.
  ///
  /// In en, this message translates to:
  /// **'Booking canceled.'**
  String get bookingCanceled;

  /// No description provided for @tooLate.
  ///
  /// In en, this message translates to:
  /// **'It\'s too late to cancel this trip.'**
  String get tooLate;

  /// No description provided for @bookingNotFound.
  ///
  /// In en, this message translates to:
  /// **'We couldn\'t find this booking.'**
  String get bookingNotFound;

  /// No description provided for @travelAgain.
  ///
  /// In en, this message translates to:
  /// **'Travel this route again'**
  String get travelAgain;

  /// No description provided for @previewTravel.
  ///
  /// In en, this message translates to:
  /// **'Preview travel day'**
  String get previewTravel;

  /// No description provided for @stageBoarding.
  ///
  /// In en, this message translates to:
  /// **'Time to board'**
  String get stageBoarding;

  /// No description provided for @stageBoardingBody.
  ///
  /// In en, this message translates to:
  /// **'Your {vehicle} leaves {place} at {time}.'**
  String stageBoardingBody(String vehicle, String place, String time);

  /// No description provided for @stageOnWay.
  ///
  /// In en, this message translates to:
  /// **'On the way'**
  String get stageOnWay;

  /// No description provided for @stageOnWayBody.
  ///
  /// In en, this message translates to:
  /// **'You arrive in {place} around {time}.'**
  String stageOnWayBody(String place, String time);

  /// No description provided for @stageArrived.
  ///
  /// In en, this message translates to:
  /// **'You\'ve arrived'**
  String get stageArrived;

  /// No description provided for @stageArrivedBody.
  ///
  /// In en, this message translates to:
  /// **'Welcome to {place}.'**
  String stageArrivedBody(String place);

  /// No description provided for @stepBoard.
  ///
  /// In en, this message translates to:
  /// **'Board'**
  String get stepBoard;

  /// No description provided for @stepRide.
  ///
  /// In en, this message translates to:
  /// **'Ride'**
  String get stepRide;

  /// No description provided for @stepArrive.
  ///
  /// In en, this message translates to:
  /// **'Arrive'**
  String get stepArrive;

  /// No description provided for @demoNext.
  ///
  /// In en, this message translates to:
  /// **'Demo: next step'**
  String get demoNext;

  /// No description provided for @demoNote.
  ///
  /// In en, this message translates to:
  /// **'This is a demo. It follows the timetable, not the live position of the bus.'**
  String get demoNote;

  /// No description provided for @finishTrip.
  ///
  /// In en, this message translates to:
  /// **'Finish trip'**
  String get finishTrip;

  /// No description provided for @payDriver.
  ///
  /// In en, this message translates to:
  /// **'{amount} DA in cash'**
  String payDriver(int amount);

  /// No description provided for @travelMap.
  ///
  /// In en, this message translates to:
  /// **'Map of the routes you have traveled'**
  String get travelMap;

  /// No description provided for @travelEmpty.
  ///
  /// In en, this message translates to:
  /// **'Every route you travel will be\ndrawn on this map.'**
  String get travelEmpty;

  /// No description provided for @travelTrips.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 trip} other{{count} trips}}'**
  String travelTrips(int count);

  /// No description provided for @travelTowns.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 town} other{{count} towns}}'**
  String travelTowns(int count);

  /// No description provided for @travelSummary.
  ///
  /// In en, this message translates to:
  /// **'{trips} between {towns}\n{hours} h {minutes} min on the road'**
  String travelSummary(String trips, String towns, int hours, int minutes);

  /// No description provided for @nextTrip.
  ///
  /// In en, this message translates to:
  /// **'Your next trip'**
  String get nextTrip;

  /// No description provided for @noNextTrip.
  ///
  /// In en, this message translates to:
  /// **'Nothing booked yet'**
  String get noNextTrip;

  /// No description provided for @openMenu.
  ///
  /// In en, this message translates to:
  /// **'Open menu'**
  String get openMenu;

  /// No description provided for @closeMenu.
  ///
  /// In en, this message translates to:
  /// **'Close menu'**
  String get closeMenu;

  /// No description provided for @menuProfile.
  ///
  /// In en, this message translates to:
  /// **'Profile'**
  String get menuProfile;

  /// No description provided for @menuHistory.
  ///
  /// In en, this message translates to:
  /// **'History'**
  String get menuHistory;

  /// No description provided for @menuFavorites.
  ///
  /// In en, this message translates to:
  /// **'Favorite buses'**
  String get menuFavorites;

  /// No description provided for @menuFrequent.
  ///
  /// In en, this message translates to:
  /// **'Frequent destinations'**
  String get menuFrequent;

  /// No description provided for @language.
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get language;

  /// No description provided for @savedCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =0{None saved yet} other{{count} saved}}'**
  String savedCount(int count);

  /// No description provided for @mostly.
  ///
  /// In en, this message translates to:
  /// **'Mostly {place}'**
  String mostly(String place);

  /// No description provided for @noTravelYet.
  ///
  /// In en, this message translates to:
  /// **'No trips yet'**
  String get noTravelYet;

  /// No description provided for @favoritesEmptyTitle.
  ///
  /// In en, this message translates to:
  /// **'No favorite buses yet'**
  String get favoritesEmptyTitle;

  /// No description provided for @favoritesEmptyBody.
  ///
  /// In en, this message translates to:
  /// **'Tap the heart on a trip to find that bus again here.'**
  String get favoritesEmptyBody;

  /// No description provided for @favoritesBody.
  ///
  /// In en, this message translates to:
  /// **'The next departure of each bus you saved.'**
  String get favoritesBody;

  /// No description provided for @addFavorite.
  ///
  /// In en, this message translates to:
  /// **'Save this bus'**
  String get addFavorite;

  /// No description provided for @removeFavorite.
  ///
  /// In en, this message translates to:
  /// **'Remove this bus from favorites'**
  String get removeFavorite;

  /// No description provided for @frequentBody.
  ///
  /// In en, this message translates to:
  /// **'Choose a place and pick your day.'**
  String get frequentBody;

  /// No description provided for @frequentEmpty.
  ///
  /// In en, this message translates to:
  /// **'The places you travel to most will appear here.'**
  String get frequentEmpty;

  /// No description provided for @frequentDetail.
  ///
  /// In en, this message translates to:
  /// **'{trips}, last time from {place}'**
  String frequentDetail(String trips, String place);

  /// No description provided for @minibus.
  ///
  /// In en, this message translates to:
  /// **'Minibus'**
  String get minibus;

  /// No description provided for @coach.
  ///
  /// In en, this message translates to:
  /// **'Coach'**
  String get coach;

  /// No description provided for @modeBus.
  ///
  /// In en, this message translates to:
  /// **'Bus trip'**
  String get modeBus;

  /// No description provided for @modeRide.
  ///
  /// In en, this message translates to:
  /// **'Ride now'**
  String get modeRide;

  /// No description provided for @rideWhere.
  ///
  /// In en, this message translates to:
  /// **'Where to?'**
  String get rideWhere;

  /// No description provided for @ridePrepare.
  ///
  /// In en, this message translates to:
  /// **'Plan a ride'**
  String get ridePrepare;

  /// No description provided for @pickup.
  ///
  /// In en, this message translates to:
  /// **'Pickup'**
  String get pickup;

  /// No description provided for @destination.
  ///
  /// In en, this message translates to:
  /// **'Destination'**
  String get destination;

  /// No description provided for @chooseDestination.
  ///
  /// In en, this message translates to:
  /// **'Choose a place'**
  String get chooseDestination;

  /// No description provided for @addStop.
  ///
  /// In en, this message translates to:
  /// **'Add a stop'**
  String get addStop;

  /// No description provided for @extraStop.
  ///
  /// In en, this message translates to:
  /// **'Stop on the way'**
  String get extraStop;

  /// No description provided for @removeStop.
  ///
  /// In en, this message translates to:
  /// **'Remove the stop'**
  String get removeStop;

  /// No description provided for @onMap.
  ///
  /// In en, this message translates to:
  /// **'Choose on the map'**
  String get onMap;

  /// No description provided for @moveMap.
  ///
  /// In en, this message translates to:
  /// **'Move the map under the pin.'**
  String get moveMap;

  /// No description provided for @useThisPlace.
  ///
  /// In en, this message translates to:
  /// **'Use this place'**
  String get useThisPlace;

  /// No description provided for @leaveNow.
  ///
  /// In en, this message translates to:
  /// **'Now'**
  String get leaveNow;

  /// No description provided for @leaveLater.
  ///
  /// In en, this message translates to:
  /// **'Later'**
  String get leaveLater;

  /// No description provided for @seePrices.
  ///
  /// In en, this message translates to:
  /// **'See prices'**
  String get seePrices;

  /// No description provided for @samePlace.
  ///
  /// In en, this message translates to:
  /// **'Choose two different places.'**
  String get samePlace;

  /// No description provided for @tooSoon.
  ///
  /// In en, this message translates to:
  /// **'Choose a time in the future.'**
  String get tooSoon;

  /// No description provided for @zoomIn.
  ///
  /// In en, this message translates to:
  /// **'Zoom in'**
  String get zoomIn;

  /// No description provided for @zoomOut.
  ///
  /// In en, this message translates to:
  /// **'Zoom out'**
  String get zoomOut;

  /// No description provided for @rideFacts.
  ///
  /// In en, this message translates to:
  /// **'{km} km, about {minutes} min'**
  String rideFacts(String km, int minutes);

  /// No description provided for @kindComfort.
  ///
  /// In en, this message translates to:
  /// **'Comfort van'**
  String get kindComfort;

  /// No description provided for @kindRegular.
  ///
  /// In en, this message translates to:
  /// **'Regular van'**
  String get kindRegular;

  /// No description provided for @kindComfortBody.
  ///
  /// In en, this message translates to:
  /// **'The whole van, newer, up to 15 people'**
  String get kindComfortBody;

  /// No description provided for @kindRegularBody.
  ///
  /// In en, this message translates to:
  /// **'The whole van, up to 15 people'**
  String get kindRegularBody;

  /// No description provided for @payment.
  ///
  /// In en, this message translates to:
  /// **'Payment'**
  String get payment;

  /// No description provided for @payCash.
  ///
  /// In en, this message translates to:
  /// **'Cash'**
  String get payCash;

  /// No description provided for @payWallet.
  ///
  /// In en, this message translates to:
  /// **'Wallet'**
  String get payWallet;

  /// No description provided for @payCard.
  ///
  /// In en, this message translates to:
  /// **'Edahabia'**
  String get payCard;

  /// No description provided for @promo.
  ///
  /// In en, this message translates to:
  /// **'Promo code'**
  String get promo;

  /// No description provided for @apply.
  ///
  /// In en, this message translates to:
  /// **'Apply'**
  String get apply;

  /// No description provided for @promoOn.
  ///
  /// In en, this message translates to:
  /// **'{code}: {amount} DA off'**
  String promoOn(String code, int amount);

  /// No description provided for @promoRemove.
  ///
  /// In en, this message translates to:
  /// **'Remove the code'**
  String get promoRemove;

  /// No description provided for @promoUnknown.
  ///
  /// In en, this message translates to:
  /// **'This code doesn\'t exist.'**
  String get promoUnknown;

  /// No description provided for @promoUsed.
  ///
  /// In en, this message translates to:
  /// **'You already used this code.'**
  String get promoUsed;

  /// No description provided for @requestRide.
  ///
  /// In en, this message translates to:
  /// **'Request'**
  String get requestRide;

  /// No description provided for @reserveRide.
  ///
  /// In en, this message translates to:
  /// **'Reserve'**
  String get reserveRide;

  /// No description provided for @noBalance.
  ///
  /// In en, this message translates to:
  /// **'Your wallet doesn\'t have enough. Top it up or pay another way.'**
  String get noBalance;

  /// No description provided for @noCard.
  ///
  /// In en, this message translates to:
  /// **'Add a card in your wallet first.'**
  String get noCard;

  /// No description provided for @rideBusy.
  ///
  /// In en, this message translates to:
  /// **'You already have a ride going on.'**
  String get rideBusy;

  /// No description provided for @rideSearching.
  ///
  /// In en, this message translates to:
  /// **'Finding your driver'**
  String get rideSearching;

  /// No description provided for @rideSearchingBody.
  ///
  /// In en, this message translates to:
  /// **'We\'re asking approved drivers nearby.'**
  String get rideSearchingBody;

  /// No description provided for @rideOnWay.
  ///
  /// In en, this message translates to:
  /// **'{name} is on the way'**
  String rideOnWay(String name);

  /// No description provided for @rideOnWayBody.
  ///
  /// In en, this message translates to:
  /// **'Meet at {place}.'**
  String rideOnWayBody(String place);

  /// No description provided for @rideHere.
  ///
  /// In en, this message translates to:
  /// **'{name} is here'**
  String rideHere(String name);

  /// No description provided for @rideHereBody.
  ///
  /// In en, this message translates to:
  /// **'Check the plate, then say your code.'**
  String get rideHereBody;

  /// No description provided for @rideGoing.
  ///
  /// In en, this message translates to:
  /// **'On your way to {place}'**
  String rideGoing(String place);

  /// No description provided for @rideGoingBody.
  ///
  /// In en, this message translates to:
  /// **'Enjoy the ride.'**
  String get rideGoingBody;

  /// No description provided for @rideDoneTitle.
  ///
  /// In en, this message translates to:
  /// **'You\'ve arrived'**
  String get rideDoneTitle;

  /// No description provided for @ridePlanned.
  ///
  /// In en, this message translates to:
  /// **'Ride reserved'**
  String get ridePlanned;

  /// No description provided for @ridePlannedBody.
  ///
  /// In en, this message translates to:
  /// **'We look for a driver when it\'s time.'**
  String get ridePlannedBody;

  /// No description provided for @demoStartNow.
  ///
  /// In en, this message translates to:
  /// **'Demo: start it now'**
  String get demoStartNow;

  /// No description provided for @rideCode.
  ///
  /// In en, this message translates to:
  /// **'Your code'**
  String get rideCode;

  /// No description provided for @cancelRide.
  ///
  /// In en, this message translates to:
  /// **'Cancel ride'**
  String get cancelRide;

  /// No description provided for @cancelRideQuestion.
  ///
  /// In en, this message translates to:
  /// **'Cancel this ride?'**
  String get cancelRideQuestion;

  /// No description provided for @cancelRideBody.
  ///
  /// In en, this message translates to:
  /// **'It\'s free until the ride starts.'**
  String get cancelRideBody;

  /// No description provided for @rideStarted.
  ///
  /// In en, this message translates to:
  /// **'The ride has already started.'**
  String get rideStarted;

  /// No description provided for @rideNotFound.
  ///
  /// In en, this message translates to:
  /// **'We couldn\'t find this ride.'**
  String get rideNotFound;

  /// No description provided for @rideDemoNote.
  ///
  /// In en, this message translates to:
  /// **'Demo: the van follows a planned route, not a real position.'**
  String get rideDemoNote;

  /// No description provided for @rideMap.
  ///
  /// In en, this message translates to:
  /// **'Map of the ride'**
  String get rideMap;

  /// No description provided for @message.
  ///
  /// In en, this message translates to:
  /// **'Message'**
  String get message;

  /// No description provided for @share.
  ///
  /// In en, this message translates to:
  /// **'Share'**
  String get share;

  /// No description provided for @safety.
  ///
  /// In en, this message translates to:
  /// **'Safety'**
  String get safety;

  /// No description provided for @chatWith.
  ///
  /// In en, this message translates to:
  /// **'Message {name}'**
  String chatWith(String name);

  /// No description provided for @chatHint.
  ///
  /// In en, this message translates to:
  /// **'Write a message'**
  String get chatHint;

  /// No description provided for @send.
  ///
  /// In en, this message translates to:
  /// **'Send'**
  String get send;

  /// No description provided for @chatEmpty.
  ///
  /// In en, this message translates to:
  /// **'Tell your driver where you are.'**
  String get chatEmpty;

  /// No description provided for @quickComing.
  ///
  /// In en, this message translates to:
  /// **'I\'m coming'**
  String get quickComing;

  /// No description provided for @quickWhere.
  ///
  /// In en, this message translates to:
  /// **'Where are you?'**
  String get quickWhere;

  /// No description provided for @quickWait.
  ///
  /// In en, this message translates to:
  /// **'Please wait for me'**
  String get quickWait;

  /// No description provided for @replyOk.
  ///
  /// In en, this message translates to:
  /// **'Alright.'**
  String get replyOk;

  /// No description provided for @replyTwo.
  ///
  /// In en, this message translates to:
  /// **'I\'m there in two minutes.'**
  String get replyTwo;

  /// No description provided for @replyHere.
  ///
  /// In en, this message translates to:
  /// **'I\'m here, with the lights on.'**
  String get replyHere;

  /// No description provided for @shareText.
  ///
  /// In en, this message translates to:
  /// **'I\'m riding with NaqlPlus from {from} to {to}. Driver: {driver}, {car}, plate {plate}.'**
  String shareText(
    String from,
    String to,
    String driver,
    String car,
    String plate,
  );

  /// No description provided for @shareCopied.
  ///
  /// In en, this message translates to:
  /// **'Trip details copied. Paste them to someone you trust.'**
  String get shareCopied;

  /// No description provided for @safetyBody.
  ///
  /// In en, this message translates to:
  /// **'If you are in danger, call now.'**
  String get safetyBody;

  /// No description provided for @police.
  ///
  /// In en, this message translates to:
  /// **'Police'**
  String get police;

  /// No description provided for @gendarmerie.
  ///
  /// In en, this message translates to:
  /// **'Gendarmerie'**
  String get gendarmerie;

  /// No description provided for @civilProtection.
  ///
  /// In en, this message translates to:
  /// **'Civil protection'**
  String get civilProtection;

  /// No description provided for @dialFailed.
  ///
  /// In en, this message translates to:
  /// **'Dial {number} on your phone.'**
  String dialFailed(String number);

  /// No description provided for @safetyTips.
  ///
  /// In en, this message translates to:
  /// **'Check the plate before you get in, sit in the back, and share your trip.'**
  String get safetyTips;

  /// No description provided for @rateTitle.
  ///
  /// In en, this message translates to:
  /// **'How was {name}?'**
  String rateTitle(String name);

  /// No description provided for @starsLabel.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 star} other{{count} stars}}'**
  String starsLabel(int count);

  /// No description provided for @tip.
  ///
  /// In en, this message translates to:
  /// **'Tip'**
  String get tip;

  /// No description provided for @noTip.
  ///
  /// In en, this message translates to:
  /// **'No tip'**
  String get noTip;

  /// No description provided for @sendRating.
  ///
  /// In en, this message translates to:
  /// **'Send'**
  String get sendRating;

  /// No description provided for @thanks.
  ///
  /// In en, this message translates to:
  /// **'Thank you for your rating.'**
  String get thanks;

  /// No description provided for @receipt.
  ///
  /// In en, this message translates to:
  /// **'Receipt'**
  String get receipt;

  /// No description provided for @fare.
  ///
  /// In en, this message translates to:
  /// **'Fare'**
  String get fare;

  /// No description provided for @discount.
  ///
  /// In en, this message translates to:
  /// **'Discount'**
  String get discount;

  /// No description provided for @rideAgain.
  ///
  /// In en, this message translates to:
  /// **'Ride again'**
  String get rideAgain;

  /// No description provided for @yourRating.
  ///
  /// In en, this message translates to:
  /// **'Your rating'**
  String get yourRating;

  /// No description provided for @segmentBuses.
  ///
  /// In en, this message translates to:
  /// **'Buses'**
  String get segmentBuses;

  /// No description provided for @segmentRides.
  ///
  /// In en, this message translates to:
  /// **'Rides'**
  String get segmentRides;

  /// No description provided for @ridesEmpty.
  ///
  /// In en, this message translates to:
  /// **'Your rides will appear here.'**
  String get ridesEmpty;

  /// No description provided for @statusScheduled.
  ///
  /// In en, this message translates to:
  /// **'Reserved'**
  String get statusScheduled;

  /// No description provided for @statusLive.
  ///
  /// In en, this message translates to:
  /// **'Now'**
  String get statusLive;

  /// No description provided for @wallet.
  ///
  /// In en, this message translates to:
  /// **'Wallet'**
  String get wallet;

  /// No description provided for @balance.
  ///
  /// In en, this message translates to:
  /// **'Balance'**
  String get balance;

  /// No description provided for @topUp.
  ///
  /// In en, this message translates to:
  /// **'Top up'**
  String get topUp;

  /// No description provided for @topUpDone.
  ///
  /// In en, this message translates to:
  /// **'{amount} DA added.'**
  String topUpDone(int amount);

  /// No description provided for @demoCard.
  ///
  /// In en, this message translates to:
  /// **'Demo Edahabia card'**
  String get demoCard;

  /// No description provided for @addDemoCard.
  ///
  /// In en, this message translates to:
  /// **'Add a demo card'**
  String get addDemoCard;

  /// No description provided for @demoMoney.
  ///
  /// In en, this message translates to:
  /// **'Demo money. No real card or payment is used.'**
  String get demoMoney;

  /// No description provided for @movements.
  ///
  /// In en, this message translates to:
  /// **'Movements'**
  String get movements;

  /// No description provided for @movementsEmpty.
  ///
  /// In en, this message translates to:
  /// **'Nothing yet.'**
  String get movementsEmpty;

  /// No description provided for @moveTopUp.
  ///
  /// In en, this message translates to:
  /// **'Top-up'**
  String get moveTopUp;

  /// No description provided for @moveRide.
  ///
  /// In en, this message translates to:
  /// **'Ride to {place}'**
  String moveRide(String place);

  /// No description provided for @moveTip.
  ///
  /// In en, this message translates to:
  /// **'Tip for the ride to {place}'**
  String moveTip(String place);

  /// No description provided for @promoCodes.
  ///
  /// In en, this message translates to:
  /// **'Promo codes to try'**
  String get promoCodes;

  /// No description provided for @promoCodesBody.
  ///
  /// In en, this message translates to:
  /// **'MARHABA takes 20% off, NAQL50 takes 50 DA off. Each works once.'**
  String get promoCodesBody;

  /// No description provided for @savedPlaces.
  ///
  /// In en, this message translates to:
  /// **'Saved places'**
  String get savedPlaces;

  /// No description provided for @savedPlacesBody.
  ///
  /// In en, this message translates to:
  /// **'One tap away when you plan a ride.'**
  String get savedPlacesBody;

  /// No description provided for @placeHome.
  ///
  /// In en, this message translates to:
  /// **'Home'**
  String get placeHome;

  /// No description provided for @placeWork.
  ///
  /// In en, this message translates to:
  /// **'Work'**
  String get placeWork;

  /// No description provided for @placeOther.
  ///
  /// In en, this message translates to:
  /// **'Other'**
  String get placeOther;

  /// No description provided for @notSet.
  ///
  /// In en, this message translates to:
  /// **'Not set yet'**
  String get notSet;

  /// No description provided for @addPlace.
  ///
  /// In en, this message translates to:
  /// **'Add a place'**
  String get addPlace;

  /// No description provided for @removePlace.
  ///
  /// In en, this message translates to:
  /// **'Remove {place}'**
  String removePlace(String place);

  /// No description provided for @notices.
  ///
  /// In en, this message translates to:
  /// **'Notifications'**
  String get notices;

  /// No description provided for @noticesEmpty.
  ///
  /// In en, this message translates to:
  /// **'Nothing new. Bookings, rides and offers will show here.'**
  String get noticesEmpty;

  /// No description provided for @unread.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =0{All read} =1{1 new} other{{count} new}}'**
  String unread(int count);

  /// No description provided for @noticeDriverFound.
  ///
  /// In en, this message translates to:
  /// **'{name} is driving to you'**
  String noticeDriverFound(String name);

  /// No description provided for @noticeArrived.
  ///
  /// In en, this message translates to:
  /// **'{name} is waiting for you'**
  String noticeArrived(String name);

  /// No description provided for @noticeRideDone.
  ///
  /// In en, this message translates to:
  /// **'You arrived at {place}. Rate your ride.'**
  String noticeRideDone(String place);

  /// No description provided for @noticeRideCanceled.
  ///
  /// In en, this message translates to:
  /// **'Ride to {place} canceled'**
  String noticeRideCanceled(String place);

  /// No description provided for @noticeBooked.
  ///
  /// In en, this message translates to:
  /// **'Bus to {place} booked, code {code}'**
  String noticeBooked(String place, String code);

  /// No description provided for @noticeBusCanceled.
  ///
  /// In en, this message translates to:
  /// **'Bus to {place} canceled'**
  String noticeBusCanceled(String place);

  /// No description provided for @noticeOffer.
  ///
  /// In en, this message translates to:
  /// **'{name} sent a price for {place}'**
  String noticeOffer(String name, String place);

  /// No description provided for @noticeAccepted.
  ///
  /// In en, this message translates to:
  /// **'Group trip to {place} confirmed with {name}'**
  String noticeAccepted(String place, String name);

  /// No description provided for @noticeApproved.
  ///
  /// In en, this message translates to:
  /// **'You can now drive with NaqlPlus'**
  String get noticeApproved;

  /// No description provided for @noticeHelp.
  ///
  /// In en, this message translates to:
  /// **'We received your report {code}'**
  String noticeHelp(String code);

  /// No description provided for @groups.
  ///
  /// In en, this message translates to:
  /// **'Group trips'**
  String get groups;

  /// No description provided for @groupNew.
  ///
  /// In en, this message translates to:
  /// **'New group trip'**
  String get groupNew;

  /// No description provided for @groupSend.
  ///
  /// In en, this message translates to:
  /// **'Ask for prices'**
  String get groupSend;

  /// No description provided for @people.
  ///
  /// In en, this message translates to:
  /// **'People'**
  String get people;

  /// No description provided for @peopleCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 person} other{{count} people}}'**
  String peopleCount(int count);

  /// No description provided for @fewerPeople.
  ///
  /// In en, this message translates to:
  /// **'Fewer people'**
  String get fewerPeople;

  /// No description provided for @morePeople.
  ///
  /// In en, this message translates to:
  /// **'More people'**
  String get morePeople;

  /// No description provided for @pickTime.
  ///
  /// In en, this message translates to:
  /// **'Time'**
  String get pickTime;

  /// No description provided for @pickDate.
  ///
  /// In en, this message translates to:
  /// **'Day'**
  String get pickDate;

  /// No description provided for @groupsEmpty.
  ///
  /// In en, this message translates to:
  /// **'No request yet.'**
  String get groupsEmpty;

  /// No description provided for @offersCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =0{Waiting for offers} =1{1 offer} other{{count} offers}}'**
  String offersCount(int count);

  /// No description provided for @offersWaiting.
  ///
  /// In en, this message translates to:
  /// **'Operators are preparing their prices.'**
  String get offersWaiting;

  /// No description provided for @forGroup.
  ///
  /// In en, this message translates to:
  /// **'for the whole group'**
  String get forGroup;

  /// No description provided for @perPerson.
  ///
  /// In en, this message translates to:
  /// **'{amount} DA per person'**
  String perPerson(int amount);

  /// No description provided for @acceptOffer.
  ///
  /// In en, this message translates to:
  /// **'Accept'**
  String get acceptOffer;

  /// No description provided for @offerAccepted.
  ///
  /// In en, this message translates to:
  /// **'Accepted offer'**
  String get offerAccepted;

  /// No description provided for @cancelRequest.
  ///
  /// In en, this message translates to:
  /// **'Cancel this trip'**
  String get cancelRequest;

  /// No description provided for @groupTooLate.
  ///
  /// In en, this message translates to:
  /// **'Group trips can\'t be canceled less than 48 hours before.'**
  String get groupTooLate;

  /// No description provided for @drive.
  ///
  /// In en, this message translates to:
  /// **'Drive'**
  String get drive;

  /// No description provided for @driveTitle.
  ///
  /// In en, this message translates to:
  /// **'Drive with NaqlPlus'**
  String get driveTitle;

  /// No description provided for @driveBody.
  ///
  /// In en, this message translates to:
  /// **'Tell us about your van. An administrator checks every driver.'**
  String get driveBody;

  /// No description provided for @vanModel.
  ///
  /// In en, this message translates to:
  /// **'Van model'**
  String get vanModel;

  /// No description provided for @plate.
  ///
  /// In en, this message translates to:
  /// **'Plate number'**
  String get plate;

  /// No description provided for @applyDrive.
  ///
  /// In en, this message translates to:
  /// **'Send my request'**
  String get applyDrive;

  /// No description provided for @drivePending.
  ///
  /// In en, this message translates to:
  /// **'Checking your request'**
  String get drivePending;

  /// No description provided for @drivePendingBody.
  ///
  /// In en, this message translates to:
  /// **'In the demo this takes a few seconds.'**
  String get drivePendingBody;

  /// No description provided for @offline.
  ///
  /// In en, this message translates to:
  /// **'You\'re offline'**
  String get offline;

  /// No description provided for @online.
  ///
  /// In en, this message translates to:
  /// **'You\'re online'**
  String get online;

  /// No description provided for @offlineBody.
  ///
  /// In en, this message translates to:
  /// **'Go online to receive rides.'**
  String get offlineBody;

  /// No description provided for @onlineBody.
  ///
  /// In en, this message translates to:
  /// **'Waiting for a passenger nearby.'**
  String get onlineBody;

  /// No description provided for @goOnline.
  ///
  /// In en, this message translates to:
  /// **'Go online'**
  String get goOnline;

  /// No description provided for @goOffline.
  ///
  /// In en, this message translates to:
  /// **'Go offline'**
  String get goOffline;

  /// No description provided for @earnedToday.
  ///
  /// In en, this message translates to:
  /// **'Earned today'**
  String get earnedToday;

  /// No description provided for @youEarn.
  ///
  /// In en, this message translates to:
  /// **'You earn'**
  String get youEarn;

  /// No description provided for @newRide.
  ///
  /// In en, this message translates to:
  /// **'New ride request'**
  String get newRide;

  /// No description provided for @accept.
  ///
  /// In en, this message translates to:
  /// **'Accept'**
  String get accept;

  /// No description provided for @decline.
  ///
  /// In en, this message translates to:
  /// **'Decline'**
  String get decline;

  /// No description provided for @jobPickup.
  ///
  /// In en, this message translates to:
  /// **'Pick up {name}'**
  String jobPickup(String name);

  /// No description provided for @jobArrived.
  ///
  /// In en, this message translates to:
  /// **'I\'ve arrived'**
  String get jobArrived;

  /// No description provided for @jobPin.
  ///
  /// In en, this message translates to:
  /// **'Ask {name} for the code'**
  String jobPin(String name);

  /// No description provided for @jobPinDemo.
  ///
  /// In en, this message translates to:
  /// **'Demo: the passenger says {pin}.'**
  String jobPinDemo(String pin);

  /// No description provided for @wrongPin.
  ///
  /// In en, this message translates to:
  /// **'That code doesn\'t match.'**
  String get wrongPin;

  /// No description provided for @jobStart.
  ///
  /// In en, this message translates to:
  /// **'Start the ride'**
  String get jobStart;

  /// No description provided for @jobRiding.
  ///
  /// In en, this message translates to:
  /// **'Drive to {place}'**
  String jobRiding(String place);

  /// No description provided for @jobFinish.
  ///
  /// In en, this message translates to:
  /// **'Finish the ride'**
  String get jobFinish;

  /// No description provided for @driveOff.
  ///
  /// In en, this message translates to:
  /// **'Approved drivers only'**
  String get driveOff;

  /// No description provided for @help.
  ///
  /// In en, this message translates to:
  /// **'Help'**
  String get help;

  /// No description provided for @helpBody.
  ///
  /// In en, this message translates to:
  /// **'Answers first, a person if you need one.'**
  String get helpBody;

  /// No description provided for @q1.
  ///
  /// In en, this message translates to:
  /// **'How do I cancel?'**
  String get q1;

  /// No description provided for @a1.
  ///
  /// In en, this message translates to:
  /// **'Open your booking or ride and tap Cancel. A bus is free to cancel until 2 hours before, a ride until it starts, a group trip until 48 hours before.'**
  String get a1;

  /// No description provided for @q2.
  ///
  /// In en, this message translates to:
  /// **'How do I pay?'**
  String get q2;

  /// No description provided for @a2.
  ///
  /// In en, this message translates to:
  /// **'Bus and van seats are paid in cash on board. Rides can be paid in cash, from your wallet or with your card.'**
  String get a2;

  /// No description provided for @q3.
  ///
  /// In en, this message translates to:
  /// **'Who are the drivers?'**
  String get q3;

  /// No description provided for @a3.
  ///
  /// In en, this message translates to:
  /// **'Every driver and operator is checked by an administrator before their first trip.'**
  String get a3;

  /// No description provided for @q4.
  ///
  /// In en, this message translates to:
  /// **'What is the code for?'**
  String get q4;

  /// No description provided for @a4.
  ///
  /// In en, this message translates to:
  /// **'Say it to your driver before leaving. It makes sure you are in the right van.'**
  String get a4;

  /// No description provided for @reportTitle.
  ///
  /// In en, this message translates to:
  /// **'Report a problem'**
  String get reportTitle;

  /// No description provided for @reportField.
  ///
  /// In en, this message translates to:
  /// **'What happened?'**
  String get reportField;

  /// No description provided for @reportShort.
  ///
  /// In en, this message translates to:
  /// **'Write at least 10 characters.'**
  String get reportShort;

  /// No description provided for @reportSent.
  ///
  /// In en, this message translates to:
  /// **'Report {code} sent.'**
  String reportSent(String code);

  /// No description provided for @editProfile.
  ///
  /// In en, this message translates to:
  /// **'Edit profile'**
  String get editProfile;

  /// No description provided for @save.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get save;

  /// No description provided for @saved.
  ///
  /// In en, this message translates to:
  /// **'Saved.'**
  String get saved;

  /// No description provided for @moveRefund.
  ///
  /// In en, this message translates to:
  /// **'Refund, ride to {place}'**
  String moveRefund(String place);

  /// No description provided for @groupDetail.
  ///
  /// In en, this message translates to:
  /// **'Offers from operators'**
  String get groupDetail;

  /// No description provided for @helpShort.
  ///
  /// In en, this message translates to:
  /// **'Questions and problems'**
  String get helpShort;

  /// No description provided for @placesCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =0{None yet} =1{1 place} other{{count} places}}'**
  String placesCount(int count);
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['ar', 'en', 'fr'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'ar':
      return AppLocalizationsAr();
    case 'en':
      return AppLocalizationsEn();
    case 'fr':
      return AppLocalizationsFr();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
