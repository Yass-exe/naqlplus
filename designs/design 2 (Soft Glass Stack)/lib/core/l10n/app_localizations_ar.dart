// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Arabic (`ar`).
class AppLocalizationsAr extends AppLocalizations {
  AppLocalizationsAr([String locale = 'ar']) : super(locale);

  @override
  String get appTitle => 'NaqlPlus';

  @override
  String goodMorning(String name) {
    return 'صباح الخير، $name';
  }

  @override
  String goodAfternoon(String name) {
    return 'مساء الخير، $name';
  }

  @override
  String goodEvening(String name) {
    return 'مساء الخير، $name';
  }

  @override
  String get whereTo => 'إلى أين الآن؟';

  @override
  String get switchToDark => 'التبديل إلى الوضع الداكن';

  @override
  String get switchToLight => 'التبديل إلى الوضع الفاتح';

  @override
  String get from => 'من';

  @override
  String get to => 'إلى';

  @override
  String get swapStops => 'تبديل الانطلاق والوصول';

  @override
  String get findTrip => 'ابحث عن رحلة';

  @override
  String get seatBooked => 'المقعد محجوز';

  @override
  String get groupTitle => 'سافروا معًا';

  @override
  String get groupBody =>
      'يوم على الشاطئ، عرس، أو رحلة مدرسية. أخبرنا بالوجهة وعدد الركاب، وسيرسل لك الناقلون السعر.';

  @override
  String get groupAction => 'خطّط لرحلة جماعية';

  @override
  String photoCredit(String place, String author) {
    return '$place. تصوير: $author، CC BY-SA 4.0';
  }

  @override
  String get today => 'اليوم';

  @override
  String get tomorrow => 'غدًا';

  @override
  String price(int amount) {
    final intl.NumberFormat amountNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String amountString = amountNumberFormat.format(amount);

    return '$amountString دج';
  }

  @override
  String get perSeat => 'للمقعد الواحد';

  @override
  String seatsLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count مقعدًا متبقيًا',
      many: '$count مقعدًا متبقيًا',
      few: '$count مقاعد متبقية',
      two: 'بقي مقعدان',
      one: 'بقي مقعد واحد',
      zero: 'مكتملة',
    );
    return '$_temp0';
  }

  @override
  String duration(int minutes) {
    return '$minutes د';
  }

  @override
  String get approvedOperator => 'ناقل معتمد';

  @override
  String vehicleSeats(String vehicle, int count) {
    return '$vehicle، عدد المقاعد: $count';
  }

  @override
  String get paymentTitle => 'الدفع نقدًا على متن الحافلة';

  @override
  String cancelRule(String time) {
    return 'إلغاء مجاني قبل: $time';
  }

  @override
  String get tripFull => 'هذه الرحلة مكتملة';

  @override
  String routeMap(String from, String to) {
    return 'خريطة الطريق من $from إلى $to';
  }

  @override
  String get loadFailed => 'تعذّر تحميل الرحلات.';

  @override
  String get tripNotFound => 'هذه الرحلة لم تعد متاحة.';

  @override
  String get tryAgain => 'إعادة المحاولة';

  @override
  String get seeTrip => 'عرض الرحلة';

  @override
  String get logIn => 'تسجيل الدخول';

  @override
  String get logInTitle => 'مرحبًا بك في NaqlPlus';

  @override
  String get logInBody => 'سجّل الدخول للعثور على رحلتك القادمة.';

  @override
  String get loginField => 'الهاتف أو اسم المستخدم';

  @override
  String get password => 'كلمة المرور';

  @override
  String get showPassword => 'إظهار كلمة المرور';

  @override
  String get hidePassword => 'إخفاء كلمة المرور';

  @override
  String get useDemo => 'جرّب الحساب التجريبي';

  @override
  String get noAccount => 'مستخدم جديد؟ أنشئ حسابًا';

  @override
  String get haveAccount => 'لديك حساب؟ سجّل الدخول';

  @override
  String get createAccount => 'إنشاء حساب';

  @override
  String welcomeName(String name) {
    return 'مرحبًا، $name';
  }

  @override
  String get yourNameHere => 'اسمك';

  @override
  String get nameField => 'ما الاسم الذي نناديك به؟';

  @override
  String get usernameField => 'اسم المستخدم';

  @override
  String get phoneField => 'رقم الهاتف';

  @override
  String get phoneHint => '0550 12 34 56';

  @override
  String get passwordHelp => '8 أحرف على الأقل';

  @override
  String get errorRequired => 'املأ هذا الحقل للمتابعة.';

  @override
  String get errorName => 'استخدم من 2 إلى 24 حرفًا.';

  @override
  String get errorUsername =>
      'استخدم من 3 إلى 20 حرفًا لاتينيًا أو رقمًا أو نقطة أو شرطة سفلية.';

  @override
  String get errorPhone => 'أدخل 10 أرقام تبدأ بـ 05 أو 06 أو 07.';

  @override
  String get errorPassword => 'استخدم 8 أحرف على الأقل.';

  @override
  String get errorWrongLogin => 'بيانات الدخول غير صحيحة.';

  @override
  String get errorUsernameTaken => 'اسم المستخدم هذا محجوز. جرّب اسمًا آخر.';

  @override
  String get errorPhoneTaken => 'رقم الهاتف هذا مرتبط بحساب.';

  @override
  String get errorGeneral => 'حدث خطأ. حاول مرة أخرى.';

  @override
  String get welcomeBody => 'مقعدك القادم على بُعد لمسات قليلة.';

  @override
  String get letsGo => 'هيا بنا';

  @override
  String get logOut => 'تسجيل الخروج';

  @override
  String get history => 'رحلاتك السابقة';

  @override
  String get historyEmpty => 'ستظهر رحلاتك هنا بعد السفر.';

  @override
  String get showAll => 'عرض الكل';

  @override
  String get completed => 'مكتملة';

  @override
  String get canceled => 'ملغاة';

  @override
  String get chooseFrom => 'الانطلاق من';

  @override
  String get chooseTo => 'الوصول إلى';

  @override
  String get findPlace => 'ابحث عن مكان';

  @override
  String get noPlace => 'لا توجد محطة بهذا الاسم.';

  @override
  String get when => 'متى';

  @override
  String get otherDay => 'يوم آخر';

  @override
  String get travelHow => 'كيف تريد أن تسافر؟';

  @override
  String get travelBus => 'حافلة جماعية';

  @override
  String get travelBusBody => 'أرخص مقعد، مع ناقلين محليين';

  @override
  String get travelRegular => 'عربة NaqlPlus العادية';

  @override
  String get travelRegularBody => '15 مقعدًا، ركاب أقل';

  @override
  String get travelComfort => 'عربة NaqlPlus المريحة';

  @override
  String get travelComfortBody => '15 مقعدًا، أحدث وأوسع';

  @override
  String priceFrom(int amount) {
    final intl.NumberFormat amountNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String amountString = amountNumberFormat.format(amount);

    return 'من $amountString دج';
  }

  @override
  String get seeDepartures => 'عرض الرحلات';

  @override
  String departureCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count رحلة',
      many: '$count رحلة',
      few: '$count رحلات',
      two: 'رحلتان',
      one: 'رحلة واحدة',
      zero: 'لا توجد رحلات',
    );
    return '$_temp0';
  }

  @override
  String get sortTime => 'الوقت';

  @override
  String get sortPrice => 'السعر';

  @override
  String get noTripsTitle => 'لا توجد رحلات هذه المرة';

  @override
  String noTripsBody(String from, String to) {
    return 'لا توجد رحلة من $from إلى $to في هذا اليوم. جرّب يومًا آخر أو محطة أو وسيلة أخرى.';
  }

  @override
  String get changeSearch => 'تعديل البحث';

  @override
  String get places => 'المقاعد';

  @override
  String get fewerPlaces => 'مقعد أقل';

  @override
  String get morePlaces => 'مقعد إضافي';

  @override
  String placeCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count مقعدًا',
      many: '$count مقعدًا',
      few: '$count مقاعد',
      two: 'مقعدان',
      one: 'مقعد واحد',
    );
    return '$_temp0';
  }

  @override
  String get total => 'المجموع';

  @override
  String get freeCancelOver => 'انتهت مهلة الإلغاء المجاني لهذه الرحلة.';

  @override
  String bookPlaces(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'احجز $count مقعدًا',
      few: 'احجز $count مقاعد',
      two: 'احجز مقعدين',
      one: 'احجز مقعدًا واحدًا',
    );
    return '$_temp0';
  }

  @override
  String get seatsGone => 'حُجزت هذه المقاعد للتو. تحقّق مما بقي.';

  @override
  String bookedTitle(String name) {
    return 'تم الحجز، $name';
  }

  @override
  String get bookingTitle => 'حجزك';

  @override
  String get showCode => 'أظهر هذا الرمز للسائق';

  @override
  String get seeBooking => 'عرض الحجز';

  @override
  String get backHome => 'العودة إلى الرئيسية';

  @override
  String get cancelBooking => 'إلغاء الحجز';

  @override
  String get cancelQuestion => 'هل تريد إلغاء هذا الحجز؟';

  @override
  String get cancelExplain => 'ستُعرض مقاعدك للبيع من جديد. الإلغاء مجاني.';

  @override
  String get keepBooking => 'الاحتفاظ به';

  @override
  String get bookingCanceled => 'تم إلغاء الحجز.';

  @override
  String get tooLate => 'فات أوان إلغاء هذه الرحلة.';

  @override
  String get bookingNotFound => 'لم نعثر على هذا الحجز.';

  @override
  String get travelAgain => 'سافر على هذا الطريق مجددًا';

  @override
  String get previewTravel => 'معاينة يوم السفر';

  @override
  String get stageBoarding => 'حان وقت الصعود';

  @override
  String stageBoardingBody(String vehicle, String place, String time) {
    return 'تنطلق رحلتك ($vehicle) من $place على الساعة $time.';
  }

  @override
  String get stageOnWay => 'في الطريق';

  @override
  String stageOnWayBody(String place, String time) {
    return 'الوصول إلى $place نحو الساعة $time.';
  }

  @override
  String get stageArrived => 'وصلت';

  @override
  String stageArrivedBody(String place) {
    return 'مرحبًا بك في $place.';
  }

  @override
  String get stepBoard => 'الصعود';

  @override
  String get stepRide => 'الطريق';

  @override
  String get stepArrive => 'الوصول';

  @override
  String get demoNext => 'تجربة: الخطوة التالية';

  @override
  String get demoNote =>
      'هذه نسخة تجريبية. تتبع الجدول الزمني، لا الموقع الفعلي للحافلة.';

  @override
  String get finishTrip => 'إنهاء الرحلة';

  @override
  String payDriver(int amount) {
    final intl.NumberFormat amountNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String amountString = amountNumberFormat.format(amount);

    return '$amountString دج نقدًا';
  }

  @override
  String get travelMap => 'خريطة الطرق التي سافرت عليها';

  @override
  String get travelEmpty => 'كل طريق تسافر عليه\nسيُرسم على هذه الخريطة.';

  @override
  String travelTrips(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count رحلة',
      many: '$count رحلة',
      few: '$count رحلات',
      two: 'رحلتان',
      one: 'رحلة واحدة',
    );
    return '$_temp0';
  }

  @override
  String travelTowns(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count مدينة',
      many: '$count مدينة',
      few: '$count مدن',
      two: 'مدينتين',
      one: 'مدينة واحدة',
    );
    return '$_temp0';
  }

  @override
  String travelSummary(String trips, String towns, int hours, int minutes) {
    return '$trips بين $towns\n$hours سا و$minutes د على الطريق';
  }

  @override
  String get nextTrip => 'رحلتك القادمة';

  @override
  String get noNextTrip => 'لا يوجد حجز بعد';

  @override
  String get openMenu => 'فتح القائمة';

  @override
  String get closeMenu => 'إغلاق القائمة';

  @override
  String get menuProfile => 'الملف الشخصي';

  @override
  String get menuHistory => 'السجل';

  @override
  String get menuFavorites => 'الحافلات المفضلة';

  @override
  String get menuFrequent => 'الوجهات المتكررة';

  @override
  String get language => 'اللغة';

  @override
  String savedCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count حافلة محفوظة',
      many: '$count حافلة محفوظة',
      few: '$count حافلات محفوظة',
      two: 'حافلتان محفوظتان',
      one: 'حافلة واحدة محفوظة',
      zero: 'لا شيء محفوظ بعد',
    );
    return '$_temp0';
  }

  @override
  String mostly(String place) {
    return 'غالبًا $place';
  }

  @override
  String get noTravelYet => 'لا توجد رحلات بعد';

  @override
  String get favoritesEmptyTitle => 'لا توجد حافلات مفضلة بعد';

  @override
  String get favoritesEmptyBody =>
      'المس القلب في صفحة الرحلة لتجد تلك الحافلة هنا.';

  @override
  String get favoritesBody => 'الرحلة القادمة لكل حافلة حفظتها.';

  @override
  String get addFavorite => 'حفظ هذه الحافلة';

  @override
  String get removeFavorite => 'إزالة هذه الحافلة من المفضلة';

  @override
  String get frequentBody => 'اختر مكانًا ثم حدّد اليوم.';

  @override
  String get frequentEmpty => 'ستظهر هنا الأماكن التي تسافر إليها كثيرًا.';

  @override
  String frequentDetail(String trips, String place) {
    return '$trips، آخر مرة من $place';
  }

  @override
  String get minibus => 'حافلة صغيرة';

  @override
  String get coach => 'حافلة كبيرة';

  @override
  String get modeBus => 'حافلة';

  @override
  String get modeRide => 'عربة نقل';

  @override
  String get rideWhere => 'إلى أين؟';

  @override
  String get ridePrepare => 'جهّز رحلتك';

  @override
  String get pickup => 'نقطة الانطلاق';

  @override
  String get destination => 'الوجهة';

  @override
  String get chooseDestination => 'اختر مكانًا';

  @override
  String get addStop => 'أضف توقفًا';

  @override
  String get extraStop => 'توقف في الطريق';

  @override
  String get removeStop => 'إزالة التوقف';

  @override
  String get onMap => 'اختر على الخريطة';

  @override
  String get moveMap => 'حرّك الخريطة تحت الدبوس.';

  @override
  String get useThisPlace => 'استخدم هذا المكان';

  @override
  String get leaveNow => 'الآن';

  @override
  String get leaveLater => 'لاحقًا';

  @override
  String get seePrices => 'عرض الأسعار';

  @override
  String get samePlace => 'اختر مكانين مختلفين.';

  @override
  String get tooSoon => 'اختر وقتًا لاحقًا.';

  @override
  String get zoomIn => 'تكبير';

  @override
  String get zoomOut => 'تصغير';

  @override
  String rideFacts(String km, int minutes) {
    return '$km كم، حوالي $minutes د';
  }

  @override
  String get kindComfort => 'عربة نقل مريحة';

  @override
  String get kindRegular => 'عربة نقل عادية';

  @override
  String get kindComfortBody => 'العربة كاملة وأحدث، حتى 15 شخصًا';

  @override
  String get kindRegularBody => 'العربة كاملة، حتى 15 شخصًا';

  @override
  String get payment => 'الدفع';

  @override
  String get payCash => 'نقدًا';

  @override
  String get payWallet => 'المحفظة';

  @override
  String get payCard => 'الذهبية';

  @override
  String get promo => 'رمز التخفيض';

  @override
  String get apply => 'تطبيق';

  @override
  String promoOn(String code, int amount) {
    final intl.NumberFormat amountNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String amountString = amountNumberFormat.format(amount);

    return '$code: تخفيض $amountString دج';
  }

  @override
  String get promoRemove => 'إزالة الرمز';

  @override
  String get promoUnknown => 'هذا الرمز غير موجود.';

  @override
  String get promoUsed => 'سبق أن استخدمت هذا الرمز.';

  @override
  String get requestRide => 'اطلب';

  @override
  String get reserveRide => 'احجز';

  @override
  String get noBalance => 'رصيد محفظتك غير كافٍ. اشحنها أو ادفع بطريقة أخرى.';

  @override
  String get noCard => 'أضف بطاقة إلى محفظتك أولًا.';

  @override
  String get rideBusy => 'لديك رحلة جارية بالفعل.';

  @override
  String get rideSearching => 'جارٍ البحث عن سائق';

  @override
  String get rideSearchingBody => 'نتواصل مع السائقين المعتمدين القريبين.';

  @override
  String rideOnWay(String name) {
    return '$name في الطريق إليك';
  }

  @override
  String rideOnWayBody(String place) {
    return 'نقطة اللقاء: $place.';
  }

  @override
  String rideHere(String name) {
    return '$name في انتظارك';
  }

  @override
  String get rideHereBody => 'تحقّق من لوحة العربة ثم قل رمزك.';

  @override
  String rideGoing(String place) {
    return 'في الطريق إلى $place';
  }

  @override
  String get rideGoingBody => 'رحلة سعيدة.';

  @override
  String get rideDoneTitle => 'وصلت';

  @override
  String get ridePlanned => 'تم حجز الرحلة';

  @override
  String get ridePlannedBody => 'سنبحث عن سائق في الموعد.';

  @override
  String get demoStartNow => 'تجربة: ابدأ الآن';

  @override
  String get rideCode => 'رمزك';

  @override
  String get cancelRide => 'إلغاء الرحلة';

  @override
  String get cancelRideQuestion => 'هل تريد إلغاء هذه الرحلة؟';

  @override
  String get cancelRideBody => 'الإلغاء مجاني قبل انطلاق الرحلة.';

  @override
  String get rideStarted => 'انطلقت الرحلة بالفعل.';

  @override
  String get rideNotFound => 'لم نعثر على هذه الرحلة.';

  @override
  String get rideDemoNote =>
      'تجربة: تتبع العربة مسارًا مخططًا لا موقعًا حقيقيًا.';

  @override
  String get rideMap => 'خريطة الرحلة';

  @override
  String get message => 'رسالة';

  @override
  String get share => 'مشاركة';

  @override
  String get safety => 'الأمان';

  @override
  String chatWith(String name) {
    return 'راسل $name';
  }

  @override
  String get chatHint => 'اكتب رسالة';

  @override
  String get send => 'إرسال';

  @override
  String get chatEmpty => 'أخبر السائق بمكانك.';

  @override
  String get quickComing => 'أنا قادم الآن';

  @override
  String get quickWhere => 'أين أنت؟';

  @override
  String get quickWait => 'انتظرني من فضلك';

  @override
  String get replyOk => 'حسنًا.';

  @override
  String get replyTwo => 'سأصل خلال دقيقتين.';

  @override
  String get replyHere => 'أنا هنا والأضواء مشتعلة.';

  @override
  String shareText(
    String from,
    String to,
    String driver,
    String car,
    String plate,
  ) {
    return 'أنا في رحلة مع NaqlPlus من $from إلى $to. السائق: $driver، $car، لوحة $plate.';
  }

  @override
  String get shareCopied => 'تم نسخ تفاصيل الرحلة. أرسلها إلى شخص تثق به.';

  @override
  String get safetyBody => 'إن كنت في خطر، اتصل فورًا.';

  @override
  String get police => 'الشرطة';

  @override
  String get gendarmerie => 'الدرك الوطني';

  @override
  String get civilProtection => 'الحماية المدنية';

  @override
  String dialFailed(String number) {
    return 'اتصل بالرقم $number من هاتفك.';
  }

  @override
  String get safetyTips =>
      'تحقّق من اللوحة قبل الركوب، واجلس في الخلف، وشارك رحلتك.';

  @override
  String rateTitle(String name) {
    return 'كيف كانت رحلتك مع $name؟';
  }

  @override
  String starsLabel(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count نجمة',
      many: '$count نجمة',
      few: '$count نجوم',
      two: 'نجمتان',
      one: 'نجمة واحدة',
    );
    return '$_temp0';
  }

  @override
  String get tip => 'إكرامية';

  @override
  String get noTip => 'بدون';

  @override
  String get sendRating => 'إرسال';

  @override
  String get thanks => 'شكرًا على تقييمك.';

  @override
  String get receipt => 'الوصل';

  @override
  String get fare => 'سعر الرحلة';

  @override
  String get discount => 'التخفيض';

  @override
  String get rideAgain => 'كرّر الرحلة';

  @override
  String get yourRating => 'تقييمك';

  @override
  String get segmentBuses => 'الحافلات';

  @override
  String get segmentRides => 'العربات';

  @override
  String get ridesEmpty => 'ستظهر رحلاتك بالعربة هنا.';

  @override
  String get statusScheduled => 'محجوزة';

  @override
  String get statusLive => 'جارية';

  @override
  String get wallet => 'المحفظة';

  @override
  String get balance => 'الرصيد';

  @override
  String get topUp => 'شحن الرصيد';

  @override
  String topUpDone(int amount) {
    final intl.NumberFormat amountNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String amountString = amountNumberFormat.format(amount);

    return 'تمت إضافة $amountString دج.';
  }

  @override
  String get demoCard => 'بطاقة الذهبية التجريبية';

  @override
  String get addDemoCard => 'أضف بطاقة تجريبية';

  @override
  String get demoMoney => 'أموال تجريبية. لا بطاقة ولا دفع حقيقي.';

  @override
  String get movements => 'العمليات';

  @override
  String get movementsEmpty => 'لا شيء بعد.';

  @override
  String get moveTopUp => 'شحن';

  @override
  String moveRide(String place) {
    return 'رحلة إلى $place';
  }

  @override
  String moveTip(String place) {
    return 'إكرامية رحلة $place';
  }

  @override
  String get promoCodes => 'رموز تخفيض للتجربة';

  @override
  String get promoCodesBody =>
      'MARHABA تخفيض 20٪، وNAQL50 تخفيض 50 دج. كل رمز مرة واحدة.';

  @override
  String get savedPlaces => 'الأماكن المحفوظة';

  @override
  String get savedPlacesBody => 'قريبة منك عند التخطيط لرحلة.';

  @override
  String get placeHome => 'المنزل';

  @override
  String get placeWork => 'العمل';

  @override
  String get placeOther => 'آخر';

  @override
  String get notSet => 'غير محدد بعد';

  @override
  String get addPlace => 'أضف مكانًا';

  @override
  String removePlace(String place) {
    return 'إزالة $place';
  }

  @override
  String get notices => 'الإشعارات';

  @override
  String get noticesEmpty => 'لا جديد. ستظهر هنا الحجوزات والرحلات والعروض.';

  @override
  String unread(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count إشعارًا جديدًا',
      many: '$count إشعارًا جديدًا',
      few: '$count إشعارات جديدة',
      two: 'إشعاران جديدان',
      one: 'إشعار جديد',
      zero: 'لا جديد',
    );
    return '$_temp0';
  }

  @override
  String noticeDriverFound(String name) {
    return '$name قادم إليك';
  }

  @override
  String noticeArrived(String name) {
    return '$name في انتظارك';
  }

  @override
  String noticeRideDone(String place) {
    return 'وصلت إلى $place. قيّم رحلتك.';
  }

  @override
  String noticeRideCanceled(String place) {
    return 'أُلغيت الرحلة إلى $place';
  }

  @override
  String noticeBooked(String place, String code) {
    return 'تم حجز الحافلة إلى $place، الرمز $code';
  }

  @override
  String noticeBusCanceled(String place) {
    return 'أُلغيت الحافلة إلى $place';
  }

  @override
  String noticeOffer(String name, String place) {
    return '$name أرسل سعرًا لرحلة $place';
  }

  @override
  String noticeAccepted(String place, String name) {
    return 'تأكدت الرحلة الجماعية إلى $place مع $name';
  }

  @override
  String get noticeApproved => 'يمكنك الآن القيادة مع NaqlPlus';

  @override
  String noticeHelp(String code) {
    return 'استلمنا بلاغك $code';
  }

  @override
  String get groups => 'الرحلات الجماعية';

  @override
  String get groupNew => 'رحلة جماعية جديدة';

  @override
  String get groupSend => 'اطلب الأسعار';

  @override
  String get people => 'الأشخاص';

  @override
  String peopleCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count شخصًا',
      many: '$count شخصًا',
      few: '$count أشخاص',
      two: 'شخصان',
      one: 'شخص واحد',
    );
    return '$_temp0';
  }

  @override
  String get fewerPeople => 'عدد أقل';

  @override
  String get morePeople => 'عدد أكبر';

  @override
  String get pickTime => 'الساعة';

  @override
  String get pickDate => 'اليوم';

  @override
  String get groupsEmpty => 'لا توجد طلبات بعد.';

  @override
  String offersCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count عرضًا',
      many: '$count عرضًا',
      few: '$count عروض',
      two: 'عرضان',
      one: 'عرض واحد',
      zero: 'في انتظار العروض',
    );
    return '$_temp0';
  }

  @override
  String get offersWaiting => 'يُعدّ الناقلون أسعارهم.';

  @override
  String get forGroup => 'للمجموعة كلها';

  @override
  String perPerson(int amount) {
    final intl.NumberFormat amountNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String amountString = amountNumberFormat.format(amount);

    return '$amountString دج للشخص';
  }

  @override
  String get acceptOffer => 'قبول';

  @override
  String get offerAccepted => 'العرض المقبول';

  @override
  String get cancelRequest => 'إلغاء هذه الرحلة';

  @override
  String get groupTooLate => 'لا يمكن الإلغاء قبل أقل من 48 ساعة من الرحلة.';

  @override
  String get drive => 'القيادة';

  @override
  String get driveTitle => 'قُد مع NaqlPlus';

  @override
  String get driveBody => 'أخبرنا عن عربتك. يتحقق مسؤول من كل سائق.';

  @override
  String get vanModel => 'طراز العربة';

  @override
  String get plate => 'رقم اللوحة';

  @override
  String get applyDrive => 'إرسال الطلب';

  @override
  String get drivePending => 'جارٍ التحقق من طلبك';

  @override
  String get drivePendingBody => 'يستغرق هذا ثوانيَ في النسخة التجريبية.';

  @override
  String get offline => 'أنت غير متصل';

  @override
  String get online => 'أنت متصل';

  @override
  String get offlineBody => 'اتصل لتستقبل الرحلات.';

  @override
  String get onlineBody => 'في انتظار راكب قريب.';

  @override
  String get goOnline => 'اتصل الآن';

  @override
  String get goOffline => 'اقطع الاتصال';

  @override
  String get earnedToday => 'أرباح اليوم';

  @override
  String get youEarn => 'تربح';

  @override
  String get newRide => 'طلب رحلة جديد';

  @override
  String get accept => 'قبول';

  @override
  String get decline => 'رفض';

  @override
  String jobPickup(String name) {
    return 'توجّه إلى $name';
  }

  @override
  String get jobArrived => 'وصلت إلى الراكب';

  @override
  String jobPin(String name) {
    return 'اطلب الرمز من $name';
  }

  @override
  String jobPinDemo(String pin) {
    return 'تجربة: يقول الراكب $pin.';
  }

  @override
  String get wrongPin => 'الرمز غير مطابق.';

  @override
  String get jobStart => 'ابدأ الرحلة';

  @override
  String jobRiding(String place) {
    return 'قُد إلى $place';
  }

  @override
  String get jobFinish => 'إنهاء الرحلة';

  @override
  String get driveOff => 'للسائقين المعتمدين';

  @override
  String get help => 'المساعدة';

  @override
  String get helpBody => 'الإجابات أولًا، وشخص يساعدك عند الحاجة.';

  @override
  String get q1 => 'كيف ألغي؟';

  @override
  String get a1 =>
      'افتح الحجز أو الرحلة والمس إلغاء. مجاني حتى ساعتين قبل الحافلة، وحتى انطلاق العربة، و48 ساعة قبل الرحلة الجماعية.';

  @override
  String get q2 => 'كيف أدفع؟';

  @override
  String get a2 =>
      'تُدفع مقاعد الحافلات والعربات نقدًا على متنها. وتُدفع الرحلات الخاصة نقدًا أو من المحفظة أو بالبطاقة.';

  @override
  String get q3 => 'من هم السائقون؟';

  @override
  String get a3 => 'يتحقق مسؤول من كل سائق وناقل قبل أول رحلة.';

  @override
  String get q4 => 'ما فائدة الرمز؟';

  @override
  String get a4 => 'قله للسائق قبل الانطلاق. يضمن أنك في العربة الصحيحة.';

  @override
  String get reportTitle => 'الإبلاغ عن مشكلة';

  @override
  String get reportField => 'ماذا حدث؟';

  @override
  String get reportShort => 'اكتب 10 أحرف على الأقل.';

  @override
  String reportSent(String code) {
    return 'تم إرسال البلاغ $code.';
  }

  @override
  String get editProfile => 'تعديل الملف الشخصي';

  @override
  String get save => 'حفظ';

  @override
  String get saved => 'تم الحفظ.';

  @override
  String moveRefund(String place) {
    return 'استرجاع، رحلة إلى $place';
  }

  @override
  String get groupDetail => 'عروض الناقلين';

  @override
  String get helpShort => 'أسئلة ومشاكل';

  @override
  String placesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count مكان',
      many: '$count مكانًا',
      few: '$count أماكن',
      two: 'مكانان',
      one: 'مكان واحد',
      zero: 'لا شيء بعد',
    );
    return '$_temp0';
  }
}
