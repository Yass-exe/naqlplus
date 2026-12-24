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
  String get notReadyYet => 'هذا الجزء غير جاهز بعد.';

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
  String get seeBuses => 'عرض الحافلات';

  @override
  String busCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count حافلة',
      many: '$count حافلة',
      few: '$count حافلات',
      two: 'حافلتان',
      one: 'حافلة واحدة',
      zero: 'لا توجد حافلات',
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
    return 'لا توجد حافلة من $from إلى $to في هذا اليوم. جرّب يومًا آخر أو محطة أخرى.';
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
}
