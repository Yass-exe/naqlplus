import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:material_ui/material_ui.dart' show GlobalMaterialLocalizations;
import 'package:intl/intl.dart' as intl;

import 'app_localizations_en.dart';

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
  static const List<Locale> supportedLocales = <Locale>[Locale('en')];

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

  /// No description provided for @yourNextTrip.
  ///
  /// In en, this message translates to:
  /// **'Your next trip'**
  String get yourNextTrip;

  /// No description provided for @seatBooked.
  ///
  /// In en, this message translates to:
  /// **'Seat booked'**
  String get seatBooked;

  /// No description provided for @leavingTomorrow.
  ///
  /// In en, this message translates to:
  /// **'Leaving tomorrow'**
  String get leavingTomorrow;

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
  /// **'per seat'**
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

  /// No description provided for @bookSeat.
  ///
  /// In en, this message translates to:
  /// **'Book a seat'**
  String get bookSeat;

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

  /// No description provided for @showMap.
  ///
  /// In en, this message translates to:
  /// **'Show map'**
  String get showMap;

  /// No description provided for @showTicket.
  ///
  /// In en, this message translates to:
  /// **'Show ticket'**
  String get showTicket;

  /// No description provided for @nextCard.
  ///
  /// In en, this message translates to:
  /// **'Next trip'**
  String get nextCard;

  /// No description provided for @cardPosition.
  ///
  /// In en, this message translates to:
  /// **'{index} of {total}'**
  String cardPosition(int index, int total);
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
      <String>['en'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en':
      return AppLocalizationsEn();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
