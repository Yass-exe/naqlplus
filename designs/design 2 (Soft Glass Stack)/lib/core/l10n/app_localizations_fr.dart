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
  String get travelHow => 'Comment voulez-vous voyager ?';

  @override
  String get travelBus => 'Bus collectif';

  @override
  String get travelBusBody =>
      'La place la moins chère, avec les transporteurs locaux';

  @override
  String get travelRegular => 'Van standard NaqlPlus';

  @override
  String get travelRegularBody => '15 places, moins de passagers';

  @override
  String get travelComfort => 'Van confort NaqlPlus';

  @override
  String get travelComfortBody => '15 places, plus récent et spacieux';

  @override
  String priceFrom(int amount) {
    final intl.NumberFormat amountNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String amountString = amountNumberFormat.format(amount);

    return 'dès $amountString DA';
  }

  @override
  String get seeDepartures => 'Voir les départs';

  @override
  String departureCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count départs',
      one: '1 départ',
      zero: 'aucun départ',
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
    return 'Aucun départ de $from à $to ce jour-là. Essayez un autre jour, un autre arrêt ou un autre transport.';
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

  @override
  String get modeBus => 'Bus';

  @override
  String get modeRide => 'Course';

  @override
  String get rideWhere => 'Où va-t-on ?';

  @override
  String get ridePrepare => 'Préparer une course';

  @override
  String get pickup => 'Départ';

  @override
  String get destination => 'Destination';

  @override
  String get chooseDestination => 'Choisir un lieu';

  @override
  String get addStop => 'Ajouter un arrêt';

  @override
  String get extraStop => 'Arrêt en chemin';

  @override
  String get removeStop => 'Retirer l\'arrêt';

  @override
  String get onMap => 'Choisir sur la carte';

  @override
  String get moveMap => 'Déplacez la carte sous le repère.';

  @override
  String get useThisPlace => 'Utiliser ce lieu';

  @override
  String get leaveNow => 'Maintenant';

  @override
  String get leaveLater => 'Plus tard';

  @override
  String get seePrices => 'Voir les prix';

  @override
  String get samePlace => 'Choisissez deux lieux différents.';

  @override
  String get tooSoon => 'Choisissez une heure à venir.';

  @override
  String get zoomIn => 'Zoomer';

  @override
  String get zoomOut => 'Dézoomer';

  @override
  String rideFacts(String km, int minutes) {
    return '$km km, environ $minutes min';
  }

  @override
  String get kindComfort => 'Van confort';

  @override
  String get kindRegular => 'Van standard';

  @override
  String get kindComfortBody => 'Le van entier, récent, jusqu\'à 15 personnes';

  @override
  String get kindRegularBody => 'Le van entier, jusqu\'à 15 personnes';

  @override
  String get payment => 'Paiement';

  @override
  String get payCash => 'Espèces';

  @override
  String get payWallet => 'Portefeuille';

  @override
  String get payCard => 'Edahabia';

  @override
  String get promo => 'Code promo';

  @override
  String get apply => 'Appliquer';

  @override
  String promoOn(String code, int amount) {
    final intl.NumberFormat amountNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String amountString = amountNumberFormat.format(amount);

    return '$code : -$amountString DA';
  }

  @override
  String get promoRemove => 'Retirer le code';

  @override
  String get promoUnknown => 'Ce code n\'existe pas.';

  @override
  String get promoUsed => 'Vous avez déjà utilisé ce code.';

  @override
  String get requestRide => 'Commander';

  @override
  String get reserveRide => 'Réserver';

  @override
  String get noBalance => 'Solde insuffisant. Rechargez ou payez autrement.';

  @override
  String get noCard => 'Ajoutez d\'abord une carte au portefeuille.';

  @override
  String get rideBusy => 'Vous avez déjà une course en cours.';

  @override
  String get rideSearching => 'Recherche d\'un chauffeur';

  @override
  String get rideSearchingBody =>
      'Nous contactons les chauffeurs agréés proches.';

  @override
  String rideOnWay(String name) {
    return '$name arrive';
  }

  @override
  String rideOnWayBody(String place) {
    return 'Rendez-vous : $place.';
  }

  @override
  String rideHere(String name) {
    return '$name est là';
  }

  @override
  String get rideHereBody => 'Vérifiez la plaque, puis donnez votre code.';

  @override
  String rideGoing(String place) {
    return 'En route vers $place';
  }

  @override
  String get rideGoingBody => 'Bon trajet.';

  @override
  String get rideDoneTitle => 'Vous êtes à destination';

  @override
  String get ridePlanned => 'Course réservée';

  @override
  String get ridePlannedBody =>
      'Nous chercherons un chauffeur à l\'heure prévue.';

  @override
  String get demoStartNow => 'Démo : lancer maintenant';

  @override
  String get rideCode => 'Votre code';

  @override
  String get cancelRide => 'Annuler la course';

  @override
  String get cancelRideQuestion => 'Annuler cette course ?';

  @override
  String get cancelRideBody =>
      'C\'est gratuit tant que la course n\'a pas commencé.';

  @override
  String get rideStarted => 'La course a déjà commencé.';

  @override
  String get rideNotFound => 'Course introuvable.';

  @override
  String get rideDemoNote =>
      'Démo : le van suit un trajet prévu, pas une position réelle.';

  @override
  String get rideMap => 'Carte de la course';

  @override
  String get message => 'Message';

  @override
  String get share => 'Partager';

  @override
  String get safety => 'Sécurité';

  @override
  String chatWith(String name) {
    return 'Écrire à $name';
  }

  @override
  String get chatHint => 'Écrire un message';

  @override
  String get send => 'Envoyer';

  @override
  String get chatEmpty => 'Dites au chauffeur où vous êtes.';

  @override
  String get quickComing => 'J\'arrive';

  @override
  String get quickWhere => 'Où êtes-vous ?';

  @override
  String get quickWait => 'Attendez-moi, s\'il vous plaît';

  @override
  String get replyOk => 'D\'accord.';

  @override
  String get replyTwo => 'J\'arrive dans deux minutes.';

  @override
  String get replyHere => 'Je suis là, feux allumés.';

  @override
  String shareText(
    String from,
    String to,
    String driver,
    String car,
    String plate,
  ) {
    return 'Je suis en course NaqlPlus de $from à $to. Chauffeur : $driver, $car, plaque $plate.';
  }

  @override
  String get shareCopied =>
      'Détails copiés. Envoyez-les à une personne de confiance.';

  @override
  String get safetyBody => 'En cas de danger, appelez tout de suite.';

  @override
  String get police => 'Police';

  @override
  String get gendarmerie => 'Gendarmerie';

  @override
  String get civilProtection => 'Protection civile';

  @override
  String dialFailed(String number) {
    return 'Composez le $number sur votre téléphone.';
  }

  @override
  String get safetyTips =>
      'Vérifiez la plaque avant de monter, asseyez-vous à l\'arrière et partagez votre trajet.';

  @override
  String rateTitle(String name) {
    return 'Comment était $name ?';
  }

  @override
  String starsLabel(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count étoiles',
      one: '1 étoile',
    );
    return '$_temp0';
  }

  @override
  String get tip => 'Pourboire';

  @override
  String get noTip => 'Sans';

  @override
  String get sendRating => 'Envoyer';

  @override
  String get thanks => 'Merci pour votre note.';

  @override
  String get receipt => 'Reçu';

  @override
  String get fare => 'Prix de la course';

  @override
  String get discount => 'Réduction';

  @override
  String get rideAgain => 'Refaire cette course';

  @override
  String get yourRating => 'Votre note';

  @override
  String get segmentBuses => 'Bus';

  @override
  String get segmentRides => 'Courses';

  @override
  String get ridesEmpty => 'Vos courses apparaîtront ici.';

  @override
  String get statusScheduled => 'Réservée';

  @override
  String get statusLive => 'En cours';

  @override
  String get wallet => 'Portefeuille';

  @override
  String get balance => 'Solde';

  @override
  String get topUp => 'Recharger';

  @override
  String topUpDone(int amount) {
    final intl.NumberFormat amountNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String amountString = amountNumberFormat.format(amount);

    return '$amountString DA ajoutés.';
  }

  @override
  String get demoCard => 'Carte Edahabia de démo';

  @override
  String get addDemoCard => 'Ajouter une carte de démo';

  @override
  String get demoMoney => 'Argent de démo. Aucune vraie carte ni paiement.';

  @override
  String get movements => 'Mouvements';

  @override
  String get movementsEmpty => 'Rien pour l\'instant.';

  @override
  String get moveTopUp => 'Recharge';

  @override
  String moveRide(String place) {
    return 'Course vers $place';
  }

  @override
  String moveTip(String place) {
    return 'Pourboire, course vers $place';
  }

  @override
  String get promoCodes => 'Codes promo à essayer';

  @override
  String get promoCodesBody =>
      'MARHABA : -20 %, NAQL50 : -50 DA. Chacun une seule fois.';

  @override
  String get savedPlaces => 'Lieux enregistrés';

  @override
  String get savedPlacesBody => 'À portée de main pour vos courses.';

  @override
  String get placeHome => 'Domicile';

  @override
  String get placeWork => 'Travail';

  @override
  String get placeOther => 'Autre';

  @override
  String get notSet => 'Pas encore défini';

  @override
  String get addPlace => 'Ajouter un lieu';

  @override
  String removePlace(String place) {
    return 'Retirer $place';
  }

  @override
  String get notices => 'Notifications';

  @override
  String get noticesEmpty =>
      'Rien de nouveau. Réservations, courses et offres s\'afficheront ici.';

  @override
  String unread(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count nouvelles',
      one: '1 nouvelle',
      zero: 'Tout est lu',
    );
    return '$_temp0';
  }

  @override
  String noticeDriverFound(String name) {
    return '$name est en chemin';
  }

  @override
  String noticeArrived(String name) {
    return '$name vous attend';
  }

  @override
  String noticeRideDone(String place) {
    return 'Vous êtes à $place. Notez la course.';
  }

  @override
  String noticeRideCanceled(String place) {
    return 'Course vers $place annulée';
  }

  @override
  String noticeBooked(String place, String code) {
    return 'Bus pour $place réservé, code $code';
  }

  @override
  String noticeBusCanceled(String place) {
    return 'Bus pour $place annulé';
  }

  @override
  String noticeOffer(String name, String place) {
    return '$name propose un prix pour $place';
  }

  @override
  String noticeAccepted(String place, String name) {
    return 'Voyage à $place confirmé avec $name';
  }

  @override
  String get noticeApproved => 'Vous pouvez conduire avec NaqlPlus';

  @override
  String noticeHelp(String code) {
    return 'Signalement $code bien reçu';
  }

  @override
  String get groups => 'Voyages de groupe';

  @override
  String get groupNew => 'Nouveau voyage';

  @override
  String get groupSend => 'Demander des prix';

  @override
  String get people => 'Personnes';

  @override
  String peopleCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count personnes',
      one: '1 personne',
    );
    return '$_temp0';
  }

  @override
  String get fewerPeople => 'Moins de personnes';

  @override
  String get morePeople => 'Plus de personnes';

  @override
  String get pickTime => 'Heure';

  @override
  String get pickDate => 'Jour';

  @override
  String get groupsEmpty => 'Aucune demande.';

  @override
  String offersCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count offres',
      one: '1 offre',
      zero: 'En attente d\'offres',
    );
    return '$_temp0';
  }

  @override
  String get offersWaiting => 'Les transporteurs préparent leurs prix.';

  @override
  String get forGroup => 'pour tout le groupe';

  @override
  String perPerson(int amount) {
    final intl.NumberFormat amountNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String amountString = amountNumberFormat.format(amount);

    return '$amountString DA par personne';
  }

  @override
  String get acceptOffer => 'Accepter';

  @override
  String get offerAccepted => 'Offre acceptée';

  @override
  String get cancelRequest => 'Annuler ce voyage';

  @override
  String get groupTooLate => 'Annulation impossible moins de 48 h avant.';

  @override
  String get drive => 'Conduire';

  @override
  String get driveTitle => 'Conduisez avec NaqlPlus';

  @override
  String get driveBody =>
      'Parlez-nous de votre van. Un administrateur vérifie chaque chauffeur.';

  @override
  String get vanModel => 'Modèle du van';

  @override
  String get plate => 'Numéro de plaque';

  @override
  String get applyDrive => 'Envoyer ma demande';

  @override
  String get drivePending => 'Vérification en cours';

  @override
  String get drivePendingBody => 'Dans la démo, cela prend quelques secondes.';

  @override
  String get offline => 'Vous êtes hors ligne';

  @override
  String get online => 'Vous êtes en ligne';

  @override
  String get offlineBody => 'Passez en ligne pour recevoir des courses.';

  @override
  String get onlineBody => 'En attente d\'un passager proche.';

  @override
  String get goOnline => 'Passer en ligne';

  @override
  String get goOffline => 'Passer hors ligne';

  @override
  String get earnedToday => 'Gagné aujourd\'hui';

  @override
  String get youEarn => 'Vous gagnez';

  @override
  String get newRide => 'Nouvelle demande';

  @override
  String get accept => 'Accepter';

  @override
  String get decline => 'Refuser';

  @override
  String jobPickup(String name) {
    return 'Allez chercher $name';
  }

  @override
  String get jobArrived => 'Je suis sur place';

  @override
  String jobPin(String name) {
    return 'Demandez le code à $name';
  }

  @override
  String jobPinDemo(String pin) {
    return 'Démo : le passager dit $pin.';
  }

  @override
  String get wrongPin => 'Ce code ne correspond pas.';

  @override
  String get jobStart => 'Démarrer la course';

  @override
  String jobRiding(String place) {
    return 'Conduisez à $place';
  }

  @override
  String get jobFinish => 'Terminer la course';

  @override
  String get driveOff => 'Chauffeurs agréés';

  @override
  String get help => 'Aide';

  @override
  String get helpBody => 'Des réponses d\'abord, quelqu\'un si besoin.';

  @override
  String get q1 => 'Comment annuler ?';

  @override
  String get a1 =>
      'Ouvrez la réservation ou la course et touchez Annuler. Gratuit jusqu\'à 2 h avant pour un bus, jusqu\'au départ pour une course, 48 h avant pour un groupe.';

  @override
  String get q2 => 'Comment payer ?';

  @override
  String get a2 =>
      'Les places de bus et de van se paient en espèces à bord. Les courses en espèces, avec le portefeuille ou la carte.';

  @override
  String get q3 => 'Qui sont les chauffeurs ?';

  @override
  String get a3 =>
      'Chaque chauffeur et transporteur est vérifié par un administrateur avant son premier trajet.';

  @override
  String get q4 => 'À quoi sert le code ?';

  @override
  String get a4 =>
      'Donnez-le au chauffeur avant de partir. Il garantit que vous êtes dans le bon van.';

  @override
  String get reportTitle => 'Signaler un problème';

  @override
  String get reportField => 'Que s\'est-il passé ?';

  @override
  String get reportShort => 'Écrivez au moins 10 caractères.';

  @override
  String reportSent(String code) {
    return 'Signalement $code envoyé.';
  }

  @override
  String get editProfile => 'Modifier le profil';

  @override
  String get save => 'Enregistrer';

  @override
  String get saved => 'Enregistré.';

  @override
  String moveRefund(String place) {
    return 'Remboursement, course vers $place';
  }

  @override
  String get groupDetail => 'Offres des transporteurs';

  @override
  String get helpShort => 'Questions et problèmes';

  @override
  String placesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count lieux',
      one: '1 lieu',
      zero: 'Aucun',
    );
    return '$_temp0';
  }
}
