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

  /// No description provided for @notReadyYet.
  ///
  /// In en, this message translates to:
  /// **'This part is not built yet.'**
  String get notReadyYet;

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

  /// No description provided for @seeBuses.
  ///
  /// In en, this message translates to:
  /// **'See buses'**
  String get seeBuses;

  /// No description provided for @busCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =0{no buses} =1{1 bus} other{{count} buses}}'**
  String busCount(int count);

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
  /// **'No bus goes from {from} to {to} on this day. Try another day or another stop.'**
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
