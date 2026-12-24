// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for French (`fr`).
class AppLocalizationsFr extends AppLocalizations {
  AppLocalizationsFr([String locale = 'fr']) : super(locale);

  @override
  String get appTitle => 'NaqlPlus';

  @override
  String goodMorning(String name) {
    return 'Bonjour, $name';
  }

  @override
  String goodAfternoon(String name) {
    return 'Bon après-midi, $name';
  }

  @override
  String goodEvening(String name) {
    return 'Bonsoir, $name';
  }

  @override
  String get whereTo => 'Où allez-vous ?';

  @override
  String get switchToDark => 'Passer en mode sombre';

  @override
  String get switchToLight => 'Passer en mode clair';

  @override
  String get from => 'De';

  @override
  String get to => 'À';

  @override
  String get swapStops => 'Inverser le départ et l\'arrivée';

  @override
  String get findTrip => 'Trouver un trajet';

  @override
  String get seatBooked => 'Place réservée';

  @override
  String get groupTitle => 'Partez ensemble';

  @override
  String get groupBody =>
      'Une journée à la plage, un mariage, une sortie scolaire. Dites-nous où et combien vous êtes, et les transporteurs vous envoient un prix.';

  @override
  String get groupAction => 'Organiser un voyage';

  @override
  String photoCredit(String place, String author) {
    return '$place. Photo : $author, CC BY-SA 4.0';
  }

  @override
  String get today => 'Aujourd\'hui';

  @override
  String get tomorrow => 'Demain';

  @override
  String price(int amount) {
    final intl.NumberFormat amountNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String amountString = amountNumberFormat.format(amount);

    return '$amountString DA';
  }

  @override
  String get perSeat => 'Par place';

  @override
  String seatsLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count places restantes',
      one: '1 place restante',
      zero: 'Complet',
    );
    return '$_temp0';
  }

  @override
  String duration(int minutes) {
    return '$minutes min';
  }

  @override
  String get approvedOperator => 'Transporteur agréé';

  @override
  String vehicleSeats(String vehicle, int count) {
    return '$vehicle, $count places';
  }

  @override
  String get paymentTitle => 'Paiement en espèces à bord';

  @override
  String cancelRule(String time) {
    return 'Annulation gratuite avant : $time';
  }

  @override
  String get tripFull => 'Ce trajet est complet';

  @override
  String routeMap(String from, String to) {
    return 'Carte du trajet de $from à $to';
  }

  @override
  String get notReadyYet => 'Cette partie n\'est pas encore prête.';

  @override
  String get loadFailed => 'Impossible de charger les trajets.';

  @override
  String get tripNotFound => 'Ce trajet n\'est plus disponible.';

  @override
  String get tryAgain => 'Réessayer';

  @override
  String get seeTrip => 'Voir le trajet';

  @override
  String get logIn => 'Se connecter';

  @override
  String get logInTitle => 'Bienvenue sur NaqlPlus';

  @override
  String get logInBody => 'Connectez-vous pour trouver votre prochain trajet.';

  @override
  String get loginField => 'Téléphone ou nom d\'utilisateur';

  @override
  String get password => 'Mot de passe';

  @override
  String get showPassword => 'Afficher le mot de passe';

  @override
  String get hidePassword => 'Masquer le mot de passe';

  @override
  String get useDemo => 'Essayer le compte démo';

  @override
  String get noAccount => 'Nouveau ? Créez un compte';

  @override
  String get haveAccount => 'Déjà un compte ? Connectez-vous';

  @override
  String get createAccount => 'Créer un compte';

  @override
  String welcomeName(String name) {
    return 'Bienvenue, $name';
  }

  @override
  String get yourNameHere => 'votre nom';

  @override
  String get nameField => 'Comment vous appeler ?';

  @override
  String get usernameField => 'Nom d\'utilisateur';

  @override
  String get phoneField => 'Numéro de téléphone';

  @override
  String get phoneHint => '0550 12 34 56';

  @override
  String get passwordHelp => 'Au moins 8 caractères';

  @override
  String get errorRequired => 'Remplissez ce champ pour continuer.';

  @override
  String get errorName => 'Entre 2 et 24 caractères.';

  @override
  String get errorUsername =>
      '3 à 20 lettres sans accent, chiffres, points ou tirets bas.';

  @override
  String get errorPhone => 'Entrez 10 chiffres commençant par 05, 06 ou 07.';

  @override
  String get errorPassword => 'Au moins 8 caractères.';

  @override
  String get errorWrongLogin => 'Identifiant ou mot de passe incorrect.';

  @override
  String get errorUsernameTaken =>
      'Ce nom d\'utilisateur est déjà pris. Essayez-en un autre.';

  @override
  String get errorPhoneTaken => 'Ce numéro a déjà un compte.';

  @override
  String get errorGeneral => 'Un problème est survenu. Réessayez.';

  @override
  String get welcomeBody => 'Votre prochaine place est à quelques gestes.';

  @override
  String get letsGo => 'C\'est parti';

  @override
  String get logOut => 'Se déconnecter';

  @override
  String get history => 'Vos trajets passés';

  @override
  String get historyEmpty => 'Vos trajets apparaîtront ici après vos voyages.';

  @override
  String get showAll => 'Tout afficher';

  @override
  String get completed => 'Terminé';

  @override
  String get canceled => 'Annulé';

  @override
  String get chooseFrom => 'Départ de';

  @override
  String get chooseTo => 'Arrivée à';

  @override
  String get findPlace => 'Chercher un lieu';

  @override
  String get noPlace => 'Aucun arrêt avec ce nom.';

  @override
  String get when => 'Quand';

  @override
  String get otherDay => 'Autre jour';

  @override
  String get seeBuses => 'Voir les bus';

  @override
  String busCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count bus',
      one: '1 bus',
      zero: 'aucun bus',
    );
    return '$_temp0';
  }

  @override
  String get sortTime => 'Heure';

  @override
  String get sortPrice => 'Prix';

  @override
  String get noTripsTitle => 'Aucun trajet cette fois';

  @override
  String noTripsBody(String from, String to) {
    return 'Aucun bus ne va de $from à $to ce jour-là. Essayez un autre jour ou un autre arrêt.';
  }

  @override
  String get changeSearch => 'Modifier ma recherche';

  @override
  String get places => 'Places';

  @override
  String get fewerPlaces => 'Une place de moins';

  @override
  String get morePlaces => 'Une place de plus';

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
  String get freeCancelOver =>
      'L\'annulation gratuite est terminée pour ce trajet.';

  @override
  String bookPlaces(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Réserver $count places',
      one: 'Réserver 1 place',
    );
    return '$_temp0';
  }

  @override
  String get seatsGone =>
      'Ces places viennent d\'être prises. Vérifiez ce qu\'il reste.';

  @override
  String bookedTitle(String name) {
    return 'C\'est réservé, $name';
  }

  @override
  String get bookingTitle => 'Votre réservation';

  @override
  String get showCode => 'Montrez ce code au chauffeur';

  @override
  String get seeBooking => 'Voir la réservation';

  @override
  String get backHome => 'Retour à l\'accueil';

  @override
  String get cancelBooking => 'Annuler la réservation';

  @override
  String get cancelQuestion => 'Annuler cette réservation ?';

  @override
  String get cancelExplain =>
      'Vos places seront remises en vente. C\'est gratuit.';

  @override
  String get keepBooking => 'La garder';

  @override
  String get bookingCanceled => 'Réservation annulée.';

  @override
  String get tooLate => 'Il est trop tard pour annuler ce trajet.';

  @override
  String get bookingNotFound => 'Réservation introuvable.';

  @override
  String get travelAgain => 'Refaire ce trajet';

  @override
  String get previewTravel => 'Aperçu du jour du voyage';

  @override
  String get stageBoarding => 'C\'est l\'heure d\'embarquer';

  @override
  String stageBoardingBody(String vehicle, String place, String time) {
    return 'Votre $vehicle part de $place à $time.';
  }

  @override
  String get stageOnWay => 'En route';

  @override
  String stageOnWayBody(String place, String time) {
    return 'Arrivée à $place vers $time.';
  }

  @override
  String get stageArrived => 'Vous voilà à destination';

  @override
  String stageArrivedBody(String place) {
    return 'Bienvenue à $place.';
  }

  @override
  String get stepBoard => 'Embarquer';

  @override
  String get stepRide => 'Rouler';

  @override
  String get stepArrive => 'Arriver';

  @override
  String get demoNext => 'Démo : étape suivante';

  @override
  String get demoNote =>
      'Ceci est une démo. Elle suit l\'horaire prévu, pas la position réelle du bus.';

  @override
  String get finishTrip => 'Terminer le trajet';

  @override
  String payDriver(int amount) {
    final intl.NumberFormat amountNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String amountString = amountNumberFormat.format(amount);

    return '$amountString DA en espèces';
  }

  @override
  String get travelMap => 'Carte des trajets que vous avez faits';

  @override
  String get travelEmpty =>
      'Chaque trajet que vous ferez\nsera dessiné sur cette carte.';

  @override
  String travelTrips(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count trajets',
      one: '1 trajet',
    );
    return '$_temp0';
  }

  @override
  String travelTowns(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count villes',
      one: '1 ville',
    );
    return '$_temp0';
  }

  @override
  String travelSummary(String trips, String towns, int hours, int minutes) {
    return '$trips entre $towns\n$hours h $minutes min sur la route';
  }

  @override
  String get nextTrip => 'Votre prochain trajet';

  @override
  String get noNextTrip => 'Aucune réservation';

  @override
  String get openMenu => 'Ouvrir le menu';

  @override
  String get closeMenu => 'Fermer le menu';

  @override
  String get menuProfile => 'Profil';

  @override
  String get menuHistory => 'Historique';

  @override
  String get menuFavorites => 'Bus favoris';

  @override
  String get menuFrequent => 'Destinations fréquentes';

  @override
  String get language => 'Langue';

  @override
  String savedCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count enregistrés',
      one: '1 enregistré',
      zero: 'Aucun pour l\'instant',
    );
    return '$_temp0';
  }

  @override
  String mostly(String place) {
    return 'Surtout $place';
  }

  @override
  String get noTravelYet => 'Aucun trajet pour l\'instant';

  @override
  String get favoritesEmptyTitle => 'Aucun bus favori';

  @override
  String get favoritesEmptyBody =>
      'Touchez le cœur sur un trajet pour retrouver ce bus ici.';

  @override
  String get favoritesBody => 'Le prochain départ de chaque bus enregistré.';

  @override
  String get addFavorite => 'Enregistrer ce bus';

  @override
  String get removeFavorite => 'Retirer ce bus des favoris';

  @override
  String get frequentBody => 'Choisissez un lieu, puis votre jour.';

  @override
  String get frequentEmpty =>
      'Les lieux où vous allez le plus apparaîtront ici.';

  @override
  String frequentDetail(String trips, String place) {
    return '$trips, la dernière fois depuis $place';
  }

  @override
  String get minibus => 'Minibus';

  @override
  String get coach => 'Autocar';
}
