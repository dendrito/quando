// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Arabic (`ar`).
class AppLocalizationsAr extends AppLocalizations {
  AppLocalizationsAr([String locale = 'ar']) : super(locale);

  @override
  String get restoreShabbatAlarms => 'استعادة تنبيهات السبت';

  @override
  String get chanukahLights => 'إضاءة شموع حانوكا';

  @override
  String get purim => 'بوريم';

  @override
  String get fastBegins => 'بداية الصوم';

  @override
  String get fastEnds => 'نهاية الصوم';

  @override
  String get fastDays => 'أيام الصيام';

  @override
  String get fastGedaliah => 'صوم جدليا';

  @override
  String get fastTevet => '10 طيبت';

  @override
  String get fastEsther => 'صوم أستير';

  @override
  String get fastTammuz => '17 تموز';

  @override
  String get tishaBav => 'تيشا بآف';

  @override
  String get festivalAlarms => 'الأعياد';

  @override
  String get undo => 'تراجع';

  @override
  String duplicatedNamed(String name) {
    return 'تم نسخ “$name”';
  }

  @override
  String deletedNamed(String name) {
    return 'تم حذف “$name”';
  }

  @override
  String get when => 'متى؟';

  @override
  String get newAtTime => 'في وقت محدد';

  @override
  String get newAtTimeHint => 'كل يوم عمل الساعة 7:00، مرة واحدة الساعة 15:30…';

  @override
  String get newAroundEvent => 'حول حدث';

  @override
  String get newAroundEventHint => 'ابحث في التقويمات وأوقات السبت والشمس، ثم رنّ قبله أو عنده أو بعده';

  @override
  String get editThisAlarm => 'تعديل هذا المنبه';

  @override
  String editNamed(String name) {
    return 'تعديل “$name”';
  }

  @override
  String get preset => 'قالب';

  @override
  String get editThisCalendarRule => 'تعديل قاعدة التقويم هذه';

  @override
  String get ringThisOneAfterAll => 'رنّ هذا على أي حال';

  @override
  String get skipJustThisOne => 'تخطَّ هذا فقط';

  @override
  String get renameGroup => 'إعادة تسمية المجموعة';

  @override
  String quickSet(String label, String time) {
    return '$label · يرنّ الساعة $time';
  }

  @override
  String get newAlarm => 'منبه جديد';

  @override
  String get appName => 'Quando?';

  @override
  String get lockMode => 'وضع القفل';

  @override
  String get calendars => 'التقويمات';

  @override
  String get settings => 'الإعدادات';

  @override
  String get nextAlarmHeading => 'المنبه التالي';

  @override
  String get nothingSet => 'لا شيء مضبوط';

  @override
  String get tagline => 'كلّ شيء في أوانه.';

  @override
  String sunriseAt(String time) {
    return 'الشروق $time';
  }

  @override
  String sunsetAt(String time) {
    return 'الغروب $time';
  }

  @override
  String get alarmsMayNotRing => 'قد لا ترنّ منبهاتك';

  @override
  String get tapToFixIt => 'انقر لإصلاحه';

  @override
  String inMinutes(int minutes) {
    return 'بعد $minutes د';
  }

  @override
  String get atSunset => 'عند الغروب';

  @override
  String get sunset => 'الغروب';

  @override
  String get shabbatModeIsOn => 'وضع السبت مفعّل';

  @override
  String nextInCity(String city) {
    return 'التالي · $city';
  }

  @override
  String get candleLighting => 'إشعال الشموع';

  @override
  String get havdalah => 'الهفدالا';

  @override
  String get shabbatAndFestivals => 'السبت والأعياد';

  @override
  String get yourAlarmsHeading => 'منبهاتك';

  @override
  String get tapWhenToAdd => 'انقر على «متى؟» لإضافة منبه.';

  @override
  String get aroundEventsHeading => 'حول الأحداث';

  @override
  String searchFor(String words) {
    return 'بحث: $words';
  }

  @override
  String get thisWeekHeading => 'منبهات هذا الأسبوع';

  @override
  String get noAlarmsThisWeek => 'لا منبهات في الأيام السبعة القادمة.';

  @override
  String get alarmsSetThemselves => 'تُضبط المنبهات تلقائيًا على هذا الهاتف كلما غيّرت شيئًا.';

  @override
  String cityTime(String city) {
    return 'توقيت $city';
  }

  @override
  String get more => 'المزيد';

  @override
  String get turnOff => 'إيقاف';

  @override
  String get turnOn => 'تشغيل';

  @override
  String get duplicate => 'نسخ';

  @override
  String get delete => 'حذف';

  @override
  String get inOneHour => 'بعد ساعة';

  @override
  String get logoLabel => 'شعار Quando?';

  @override
  String get noTimesSet => 'لا أوقات مضبوطة';

  @override
  String get atTheMoment => 'في اللحظة نفسها';

  @override
  String timesRange(int count, String from, String to) {
    return '$count مرات · من $from إلى $to';
  }

  @override
  String spanDays(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n يوم',
      many: '$n يومًا',
      few: '$n أيام',
      two: 'يومان',
      one: 'يوم واحد',
    );
    return '$_temp0';
  }

  @override
  String spanHours(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n ساعة',
      many: '$n ساعة',
      few: '$n ساعات',
      two: 'ساعتان',
      one: 'ساعة واحدة',
    );
    return '$_temp0';
  }

  @override
  String spanMinutes(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n دقيقة',
      many: '$n دقيقة',
      few: '$n دقائق',
      two: 'دقيقتان',
      one: 'دقيقة واحدة',
    );
    return '$_temp0';
  }

  @override
  String spanSeconds(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n ثانية',
      many: '$n ثانية',
      few: '$n ثوانٍ',
      two: 'ثانيتان',
      one: 'ثانية واحدة',
    );
    return '$_temp0';
  }

  @override
  String get now => 'الآن';

  @override
  String spanBefore(String span) {
    return 'قبل $span';
  }

  @override
  String spanAfter(String span) {
    return 'بعد $span';
  }

  @override
  String alarmCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n منبه',
      many: '$n منبهًا',
      few: '$n منبهات',
      two: 'منبهان',
      one: 'منبه واحد',
    );
    return '$_temp0';
  }

  @override
  String get allOn => 'كلها مفعّلة';

  @override
  String get allOff => 'كلها متوقفة';

  @override
  String someOn(int n) {
    return '$n مفعّلة';
  }

  @override
  String skippedBody(String body) {
    return 'تم التخطي · $body';
  }

  @override
  String timeToTime(String from, String to) {
    return '$from – $to';
  }

  @override
  String skippedCount(int n) {
    return '$n متخطاة';
  }

  @override
  String get sunNoRiseSet => 'الشمس لا تشرق ولا تغرب هنا اليوم';

  @override
  String sunProgress(int percent) {
    return 'قطعت الشمس $percent% من النهار';
  }

  @override
  String get sunIsDown => 'غربت الشمس';

  @override
  String get searchCity => 'ابحث عن مدينة';

  @override
  String get tomorrowLower => 'غدًا';

  @override
  String get yesterdayLower => 'أمس';

  @override
  String get worldClocksHeading => 'ساعات العالم';

  @override
  String get add => 'إضافة';

  @override
  String cityHere(String city) {
    return '$city · هنا';
  }

  @override
  String get worldClocksHint => 'أضف مدنًا لترى وقتها هنا. اسحب لليسار لإزالة مدينة.';

  @override
  String get groupNameHint => 'العمل، الأطفال، النادي…';

  @override
  String get cancel => 'إلغاء';

  @override
  String get ok => 'حسنًا';

  @override
  String get noGroup => 'بلا مجموعة';

  @override
  String get newGroupEllipsis => 'مجموعة جديدة…';

  @override
  String get newGroup => 'مجموعة جديدة';

  @override
  String secondsShort(int n) {
    return '$n ث';
  }

  @override
  String minutesShort(int n) {
    return '$n د';
  }

  @override
  String get minutes => 'دقائق';

  @override
  String get ringFor => 'مدة الرنين';

  @override
  String get seconds => 'ثوانٍ';

  @override
  String get oneSecondLess => 'ثانية أقل';

  @override
  String get oneSecondMore => 'ثانية أكثر';

  @override
  String inDays(int d) {
    return 'بعد $d ي';
  }

  @override
  String inDaysHours(int d, int h) {
    return 'بعد $d ي $h س';
  }

  @override
  String inHours(int h) {
    return 'بعد $h س';
  }

  @override
  String inHoursMinutes(int h, int m) {
    return 'بعد $h س $m د';
  }

  @override
  String inMins(int m) {
    return 'بعد $m د';
  }

  @override
  String placeChange(String city, String where) {
    return '$city · $where · تغيير';
  }

  @override
  String get israel => 'إسرائيل';

  @override
  String get outsideIsrael => 'خارج إسرائيل';

  @override
  String get comingUpHeading => 'قريبًا';

  @override
  String get lockForShabbat => 'اقفل الهاتف للسبت';

  @override
  String get lockForShabbatHint => 'من إشعال الشموع حتى الهفدالا، وفي الأعياد أيضًا';

  @override
  String get ownShabbatAlarmsHeading => 'منبهات السبت الخاصة بك';

  @override
  String get addShabbatAlarm => 'أضف منبهًا للسبت أو العيد';

  @override
  String get readyMadeHeading => 'منبهات جاهزة';

  @override
  String bringBackDeleted(int n) {
    return 'استعادة المحذوفة ($n)';
  }

  @override
  String get presetsHint => 'انقر على منبه لتغيير أوقاته. اسحب لحذفه.';

  @override
  String get lockSentence => 'اجعل الهاتف ساعة ومنبهات فقط، للسبت أو لليلة مركّزة.';

  @override
  String get lockExplain =>
      'أثناء القفل يعرض Quando? الوقت والمنبه التالي وموعد انتهاء القفل فقط. تبقى المنبهات تعمل ولا يمكن تغيير أي شيء حتى يُفتح.';

  @override
  String get lockNowHeading => 'اقفل الآن';

  @override
  String get lockAutoHeading => 'اقفل تلقائيًا';

  @override
  String get shabbatAndFestivalsLong => 'السبت والأعياد';

  @override
  String get fromCandleToHavdalah => 'من إشعال الشموع حتى الهفدالا';

  @override
  String get lockCalendarWord => 'أثناء أحداث التقويم التي تحتوي هذه الكلمة';

  @override
  String get lockCalendarWordHint => 'مثل قفل، امتحان، تركيز';

  @override
  String get leaveEmptyForNone => 'اتركه فارغًا لعدم التفعيل';

  @override
  String get connectCalendarsFirst => 'اربط التقويمات أولًا (أيقونة التقويم)';

  @override
  String get openWhenLockStarts => 'افتح Quando? عند بدء القفل';

  @override
  String get openWhenLockStartsHint => 'صوت هادئ لثانية واحدة يُظهر Quando? ليقفل';

  @override
  String get pinToScreen => 'ثبّت Quando? على الشاشة';

  @override
  String get pinToScreenHint =>
      'لا تُفتح التطبيقات الأخرى أثناء القفل. يطلب Android التأكيد في المرة الأولى.';

  @override
  String get noLocksComingUp => 'لا أقفال قادمة.';

  @override
  String get leaveLockEarly => 'للخروج مبكرًا، اضغط مطولًا على “اضغط مطولًا لفتح القفل” لمدة 3 ثوانٍ.';

  @override
  String get locked => 'مقفل';

  @override
  String get shabbatShalom => 'شبات شالوم';

  @override
  String get chagSameach => 'حاج سميّاح';

  @override
  String get unlocksHeading => 'يُفتح';

  @override
  String get nowCap => 'الآن';

  @override
  String get nextAlarm => 'المنبه التالي';

  @override
  String get holdToUnlock => 'اضغط مطولًا لفتح القفل';

  @override
  String get lockSentenceCalm => 'اقفل الهاتف على الساعة والمنبهات: لامتحان أو اجتماع أو أمسية هادئة.';

  @override
  String get lockCalendarHeading => 'مع تقويمك';

  @override
  String get lockCalendarExplain =>
      'اقفل خلال حدث، أو من حدث حتى الحدث التالي الذي تسمّيه. يعمل مع أي تقويم اخترته، حتى المشترك.';

  @override
  String get lockAddCalendar => 'إضافة قفل من التقويم';

  @override
  String get lockEditCalendar => 'قفل من التقويم';

  @override
  String get lockDuring => 'خلال حدث';

  @override
  String get lockBetween => 'بين حدثين';

  @override
  String get lockStartsAt => 'أحداث باسم…';

  @override
  String get lockStartsAtBetween => 'يبدأ عند حدث باسم…';

  @override
  String get lockEndsAt => 'ينتهي عند الحدث التالي باسم…';

  @override
  String get lockStartHint => 'مثل امتحان، تركيز، رياضة';

  @override
  String get lockEndHint => 'مثل في البيت';

  @override
  String get lockAnyCalendar => 'أي تقويم';

  @override
  String get lockNoMatches => 'لا شيء يطابق في تقويماتك بعد.';

  @override
  String get lockNextTimes => 'المرات التالية';

  @override
  String lockDuringTitle(String a) {
    return 'خلال «$a»';
  }

  @override
  String lockBetweenTitle(String a, String b) {
    return 'من «$a» حتى «$b» التالي';
  }

  @override
  String lockShabbatCalendarFound(String name) {
    return '«$name» فيه أوقات السبت.';
  }

  @override
  String get lockShabbatFromCalendar => 'القفل من إشعال الشموع حتى الهفدالا';

  @override
  String get lockShabbatFromCalendarHint => 'يستخدم أوقات ذلك التقويم، مع شموع على الشاشة.';

  @override
  String get lockMoreWays => 'طرق أخرى للقفل';

  @override
  String get lockQuietTime => 'وقت هادئ';

  @override
  String nextCandleLightingFrom(String time, String name) {
    return 'إشعال الشموع التالي: $time، من $name';
  }

  @override
  String get calendarAlarm => 'منبه التقويم';

  @override
  String get connectCalendars => 'اربط التقويمات';

  @override
  String get calendarAlarmsHeading => 'منبهات التقويم';

  @override
  String get calendarNoneYet => 'لا شيء بعد. ابدأ بهذا ثم غيّره كما تشاء:';

  @override
  String get fifteenBeforeEvery => 'قبل كل حدث بـ15 دقيقة';

  @override
  String get useTheseCalendarsHeading => 'استخدم هذه التقويمات';

  @override
  String get noTimedEvents => 'لا أحداث قادمة بوقت محدد في هذه التقويمات.';

  @override
  String get atTheStart => 'عند البداية';

  @override
  String everyForBefore(String every, String span) {
    return 'كل $every لمدة $span قبله';
  }

  @override
  String spanAfterItEnds(String span) {
    return 'بعد انتهائه بـ$span';
  }

  @override
  String get noAlarmsChosen => 'لم يتم اختيار منبهات';

  @override
  String get gentleWakeUp => 'استيقاظ لطيف';

  @override
  String gentleSummary(int minutes, String sound) {
    return 'قبل $minutes د · $sound';
  }

  @override
  String get off => 'متوقف';

  @override
  String get gentleSentence => 'يبدأ صوت هادئ بلطف قبل منبهك، فلا تستيقظ فجأة أبدًا.';

  @override
  String get gentleExplain => 'يعلو ببطء، ويخرجك من النوم الخفيف، ويتوقف قبيل رنين المنبه.';

  @override
  String get startsBeforeHeading => 'يبدأ قبل المنبه';

  @override
  String get leadUpSoundHeading => 'صوت التمهيد';

  @override
  String get listen => 'استمع';

  @override
  String get whoRecordedThese => 'من سجّل هذه الأصوات';

  @override
  String get done => 'تم';

  @override
  String get soundCredits => 'حقوق الأصوات';

  @override
  String yourTimeCity(String city) {
    return 'وقتك ($city)';
  }

  @override
  String get anotherCity => 'مدينة أخرى…';

  @override
  String get ringingIn5 => 'يرنّ بعد 5 ثوانٍ…';

  @override
  String get alarmSaved => 'تم حفظ المنبه.';

  @override
  String alarmSetFor(String span) {
    return 'المنبه بعد $span.';
  }

  @override
  String hoursMinutesShort(int h, int m) {
    return '$h س $m د';
  }

  @override
  String get editAlarm => 'تعديل المنبه';

  @override
  String get previewCaps => 'معاينة';

  @override
  String get saveCaps => 'حفظ';

  @override
  String cityTimeForYou(String city, String time) {
    return 'توقيت $city · $time عندك';
  }

  @override
  String repeatHeading(String repeat) {
    return 'تكرار · $repeat';
  }

  @override
  String get labelField => 'التسمية (تُقرأ بصوت عالٍ إذا كانت المنبهات الناطقة مفعّلة)';

  @override
  String get group => 'المجموعة';

  @override
  String ringsForHeading(String span) {
    return 'يرنّ لمدة $span';
  }

  @override
  String useDefault(String value) {
    return 'استخدم الافتراضي ($value)';
  }

  @override
  String get save => 'حفظ';

  @override
  String get sameTime => 'نفس الوقت';

  @override
  String get untilYouStopIt => 'حتى توقفه';

  @override
  String get alarm => 'منبه';

  @override
  String get once => 'مرة واحدة';

  @override
  String get everyDay => 'كل يوم';

  @override
  String get weekdays => 'أيام العمل';

  @override
  String get weekends => 'عطلات نهاية الأسبوع';

  @override
  String timeInCity(String time, String city) {
    return '$time بتوقيت $city';
  }

  @override
  String eventsMatching(String words) {
    return 'أحداث تحتوي “$words”';
  }

  @override
  String get everyEvent => 'كل حدث';

  @override
  String get sunrise => 'الشروق';

  @override
  String havdalahEndOf(String day) {
    return 'الهفدالا · نهاية $day';
  }

  @override
  String get yomTov => 'يوم طوف';

  @override
  String get shabbat => 'السبت';

  @override
  String get presetCountdown => 'العد التنازلي لإشعال الشموع';

  @override
  String get presetHourly => 'كل ساعة، بدءًا من 6 ساعات قبله';

  @override
  String get presetDailyWeek => 'مرة يوميًا، في الأسبوع السابق';

  @override
  String get presetSecondNight => 'شموع الليلة الثانية';

  @override
  String get presetFridayReminder => 'تذكير قبل 3 ساعات: اشحن هاتفك';

  @override
  String get presetFridayReminderLabel => 'اشحن هاتفك واضبط منبهات الغد';

  @override
  String get presetSunset => 'الغروب، وقبله بـ15 دقيقة';

  @override
  String get pesach => 'عيد الفصح (بيسح)';

  @override
  String get shavuot => 'شفوعوت';

  @override
  String get roshHashanah => 'روش هشناه';

  @override
  String get yomKippur => 'يوم الغفران';

  @override
  String get sukkot => 'سوكوت';

  @override
  String get sheminiAtzeret => 'شميني عتسيرت';

  @override
  String get simchatTorah => 'سمحات توراه';

  @override
  String get readyNotifications => 'إظهار المنبهات';

  @override
  String get readyNotificationsWhy => 'يتيح ظهور شاشة المنبه وزر الإيقاف.';

  @override
  String get readyFullScreen => 'الرنين فوق شاشة القفل';

  @override
  String get readyFullScreenWhy => 'يعرض المنبه بملء الشاشة، حتى والهاتف مقفل.';

  @override
  String get readyExact => 'الرنين في الدقيقة تمامًا';

  @override
  String get readyExactWhy => 'بدون هذا قد يؤخر الهاتف المنبهات بضع دقائق.';

  @override
  String get readyBattery => 'الاستمرار مع توفير البطارية';

  @override
  String get readyBatteryWhy => 'يمنع توفير البطارية من كتم المنبهات ليلًا.';

  @override
  String get tipXiaomi =>
      'هواتف Xiaomi: في الإعدادات › التطبيقات › Quando? فعّل التشغيل التلقائي واضبط توفير البطارية على بلا قيود.';

  @override
  String get tipSamsung =>
      'هواتف Samsung: في الإعدادات › البطارية › حدود الاستخدام في الخلفية تأكد أن Quando? ليس في وضع السكون.';

  @override
  String get tipHuawei =>
      'هواتف Huawei وHonor: في الإعدادات › البطارية › تشغيل التطبيقات اضبط Quando? على الإدارة اليدوية واسمح بكل شيء.';

  @override
  String get tipOther =>
      'على هذا الهاتف: في الإعدادات › البطارية اسمح لـQuando? بالعمل في الخلفية وأوقف التحسين.';

  @override
  String get testRing => 'رنين تجريبي';

  @override
  String get testRingBody => 'يستطيع Quando? إيقاظك';

  @override
  String get ringsIn20 => 'يرنّ بعد 20 ثانية. اقفل هاتفك الآن وانتظر.';

  @override
  String get readyToRing => 'جاهز للرنين';

  @override
  String get checkingPhone => 'جارٍ فحص هاتفك…';

  @override
  String get phoneReady => 'هاتفك جاهز ليرنّ كل منبه في وقته.';

  @override
  String thingsNeedFixing(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'هناك $n أمرًا يحتاج إصلاحًا، وإلا قد لا ترنّ المنبهات.',
      few: 'هناك $n أمور تحتاج إصلاحًا، وإلا قد لا ترنّ المنبهات.',
      two: 'هناك أمران يحتاجان إصلاحًا، وإلا قد لا ترنّ المنبهات.',
      one: 'هناك أمر واحد يحتاج إصلاحًا، وإلا قد لا ترنّ المنبهات.',
    );
    return '$_temp0';
  }

  @override
  String get fix => 'إصلاح';

  @override
  String get testIn20 => 'تجربة: يرنّ بعد 20 ثانية';

  @override
  String get testIn20Hint => 'اقفل هاتفك وضعه جانبًا. إذا رنّ المنبه بملء الشاشة فكل شيء جاهز.';

  @override
  String get readyToRingHint => 'تحقق أن هاتفك يرنّ كل منبه في وقته';

  @override
  String get connections => 'الاتصالات';

  @override
  String get timeZoneHeading => 'المنطقة الزمنية';

  @override
  String get followPhone => 'اتبع الهاتف';

  @override
  String followPhoneNow(String city) {
    return 'الآن $city. تتغير وحدها عند السفر.';
  }

  @override
  String get zoneFixed => 'ثابتة. تحافظ المنبهات على هذا الوقت حتى عند السفر.';

  @override
  String get shabbatCityHeading => 'مدينة السبت';

  @override
  String get inIsraelOneDay => 'في إسرائيل (يوم عيد واحد)';

  @override
  String candleMinutesHeading(int n) {
    return 'الشموع: قبل الغروب بـ$n دقيقة';
  }

  @override
  String get endOfShabbatHeading => 'نهاية السبت والأعياد';

  @override
  String get nightfallGeonim => 'ظهور النجوم (الجيونيم، 8.5°)';

  @override
  String get sephardiLondon => 'S&P London';

  @override
  String get rabbeinuTam => '72 دقيقة بعد الغروب (رابينو تام)';

  @override
  String get whenAlarmRingsHeading => 'عندما يرنّ المنبه';

  @override
  String get recordOrAddSounds => 'سجّل أو أضف أصواتًا';

  @override
  String get ringsForThisLong => 'يرنّ هذه المدة ثم يتوقف وحده';

  @override
  String get sameFades => 'نفس التلاشي لكل المنبهات';

  @override
  String get sameFadesOn => 'يحل محل تلاشي كل منبه. يحتفظ كل منبه بمستوى صوته.';

  @override
  String get sameFadesOff => 'متوقف: يستخدم كل منبه التلاشي المضبوط في إعدادات الصوت الخاصة به.';

  @override
  String get sayItOutLoud => 'انطقه بصوت عالٍ';

  @override
  String get sayItOutLoudHint => 'يقرأ الغرض من المنبه، مثل “إشعال الشموع، قبل 15 دقيقة”';

  @override
  String get noSnooze => 'بلا غفوة';

  @override
  String snoozeUpTo(int times, int minutes) {
    return 'غفوة حتى $times× لمدة $minutes د';
  }

  @override
  String get wakeUpCheck => 'تحقق الاستيقاظ';

  @override
  String get wakeUpCheckHint => 'بعد إيقافه يرنّ مجددًا بعد 3 دقائق ما لم تنقر “استيقظت”';

  @override
  String get solveSum => 'حل مسألة حسابية للإيقاف';

  @override
  String get provesAwake => 'يثبت أنك مستيقظ';

  @override
  String get shabbatNoTasks =>
      'في السبت والأعياد لا ينطبق أي من هذا: تتوقف المنبهات وحدها ولا تطلب لمس الهاتف أبدًا.';

  @override
  String get testAlarmIn1 => 'شغّل منبهًا تجريبيًا بعد دقيقة';

  @override
  String get timesDisclaimer =>
      'تُحسب الأوقات على الهاتف. في الحالات الحدّية اسأل حاخامك أو راجع تقويم الجماعة.';

  @override
  String get recommended => 'موصى به';

  @override
  String get chooseCity => 'اختر مدينة';

  @override
  String get testOnlyOnPhone => 'المنبهات التجريبية تعمل على الهاتف فقط.';

  @override
  String get testAlarm => 'منبه تجريبي';

  @override
  String get testAlarmBody => 'هكذا سترنّ منبهاتك';

  @override
  String get testAlarmIn1Set => 'منبه تجريبي بعد دقيقة. يمكنك قفل هاتفك.';

  @override
  String get presetGone => 'هذا القالب لم يعد موجودًا.';

  @override
  String get editPreset => 'تعديل القالب';

  @override
  String get on => 'مفعّل';

  @override
  String get ringsHeading => 'يرنّ';

  @override
  String get noTimesYet => 'لا أوقات بعد. أضف واحدًا أدناه.';

  @override
  String get atTheMomentItself => 'في اللحظة نفسها';

  @override
  String get remove => 'إزالة';

  @override
  String get addATime => 'إضافة وقت';

  @override
  String get resetPreset => 'إعادة إلى الأصل';

  @override
  String get skipOneHint => 'لتخطي منبه واحد، انقر عليه في “منبهات هذا الأسبوع” على الشاشة الرئيسية.';

  @override
  String get unitMinutes => 'دقائق';

  @override
  String get unitHours => 'ساعات';

  @override
  String get unitDays => 'أيام';

  @override
  String get before => 'قبل';

  @override
  String get after => 'بعد';

  @override
  String get oneWeek => 'أسبوع';

  @override
  String daysShort(int n) {
    return '$n ي';
  }

  @override
  String hoursShort(int n) {
    return '$n س';
  }

  @override
  String get howToSearch => 'كيفية البحث';

  @override
  String get searchHelpWord => 'العنوان يحتوي “dentist” بأي حالة أحرف';

  @override
  String get searchHelpStar => '* تعني أي أحرف: dentist، dentures';

  @override
  String get searchHelpQuestion => '? تعني حرفًا واحدًا: yoga، toga';

  @override
  String get searchHelpPhrase => 'هذه العبارة بالضبط';

  @override
  String get searchHelpAnd => 'الكلمتان معًا (AND)';

  @override
  String get searchHelpOr => 'أيٌّ منهما. | تعمل أيضًا';

  @override
  String get searchHelpNot => 'استبعاد. NOT و ! تعملان أيضًا';

  @override
  String get searchHelpBrackets => 'الأقواس تجمع الكلمات';

  @override
  String get searchHelpEmpty => 'اتركه فارغًا ليرنّ عند كل حدث.';

  @override
  String get customTime => 'وقت آخر';

  @override
  String get other => 'أخرى';

  @override
  String get sun => 'الشمس';

  @override
  String get calendar => 'التقويم';

  @override
  String get newEventAlarm => 'منبه حدث جديد';

  @override
  String get eventAlarm => 'منبه حدث';

  @override
  String get findEventsHeading => 'ابحث عن أحداث';

  @override
  String get searchEventsHint => 'ابحث: طبيب أسنان، نادي OR يوغا، أسنا*…';

  @override
  String get alsoBuiltInTimes => 'وأيضًا أوقات السبت والأعياد والشمس';

  @override
  String get alsoBuiltInTimesHint => 'مثل “شمو*”، “الهفدالا”، “الغروب”';

  @override
  String get allMyCalendars => 'كل تقويماتي';

  @override
  String get connectToSearch => 'اربط التقويمات للبحث فيها';

  @override
  String get searching => 'جارٍ البحث…';

  @override
  String get nothingMatches60 => 'لا نتائج في الأيام الستين القادمة';

  @override
  String eventsIn60(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n حدثًا في الأيام الستين القادمة',
      few: '$n أحداث في الأيام الستين القادمة',
      two: 'حدثان في الأيام الستين القادمة',
      one: 'حدث واحد في الأيام الستين القادمة',
    );
    return '$_temp0';
  }

  @override
  String nextRingsAt(String times, String title) {
    return 'التالي: يرنّ الساعة $times لـ“$title”';
  }

  @override
  String showMoreLeft(int n) {
    return 'عرض المزيد (بقي $n)';
  }

  @override
  String get ringBeforeStartsHeading => 'رنّ قبل البداية';

  @override
  String get ringWhenStarts => 'رنّ عند البداية';

  @override
  String get repeatBeforeHeading => 'وكرّر قبله';

  @override
  String get everyPrefix => 'كل ';

  @override
  String get offLower => 'متوقف';

  @override
  String get forInfix => '  لمدة ';

  @override
  String get ringAfterEndsHeading => 'رنّ بعد الانتهاء';

  @override
  String get nameOptional => 'الاسم (اختياري)';

  @override
  String get toppedUp => 'المنبهات مضبوطة للأيام السبعة القادمة وتُجدد كلما فتحت Quando?.';

  @override
  String get back => 'رجوع';

  @override
  String get next => 'التالي';

  @override
  String get stepWhichEvents => 'أي أحداث';

  @override
  String get stepWhenToRing => 'متى يرنّ';

  @override
  String get stepHowItRings => 'كيف يرنّ';

  @override
  String defaultNamed(String name) {
    return 'الافتراضي ($name)';
  }

  @override
  String get phoneAlarmSound => 'صوت منبه الهاتف';

  @override
  String get onlineRadio => 'راديو عبر الإنترنت';

  @override
  String songLinkOpens(String app) {
    return 'رابط أغنية · يفتح $app';
  }

  @override
  String get builtIn => 'مدمج';

  @override
  String get yourRecording => 'تسجيلك';

  @override
  String get sound => 'الصوت';

  @override
  String get wakeToOwnSound => 'استيقظ على صوتك الخاص';

  @override
  String get wakeToOwnSoundHint => 'صوتك، أغنية، Spotify أو راديو مباشر';

  @override
  String musicAdded(String name) {
    return 'تمت إضافة $name. اختره صوتًا لأي منبه.';
  }

  @override
  String get playlists => 'قوائم التشغيل';

  @override
  String get likedSongs => 'الأغاني المفضلة';

  @override
  String get noPlaylists => 'لا قوائم تشغيل بعد.';

  @override
  String get noLikedSongs => 'لا أغاني مفضلة بعد.';

  @override
  String get needsMic => 'يحتاج Quando? إلى الميكروفون للتسجيل.';

  @override
  String recordingN(int n) {
    return 'تسجيل $n';
  }

  @override
  String couldNotAddFile(String error) {
    return 'تعذرت إضافة الملف: $error';
  }

  @override
  String get addSongLink => 'إضافة رابط أغنية';

  @override
  String get songLink => 'رابط الأغنية';

  @override
  String get songLinkHowTo =>
      'في Spotify أو Apple Music أو YouTube أو YouTube Music أو SoundCloud انقر مشاركة ثم نسخ الرابط، والصقه هنا.';

  @override
  String get songNameHint => 'الاسم، مثل قائمة الصباح';

  @override
  String get whenAlarmGoesOffHeading => 'عندما يرنّ المنبه';

  @override
  String get playTheSong => 'شغّل الأغنية';

  @override
  String get ringThenOpen => 'رنّ ثم افتح';

  @override
  String get playTheSongHint =>
      'يفتح تطبيقها ويشغّلها. إذا بقي صامتًا 10 ثوانٍ يرنّ الصوت الاحتياطي، فتستيقظ دائمًا. المنبهات ذات المهمة ترنّ أولًا ثم تفتحها.';

  @override
  String get ringThenOpenHint => 'يرنّ الصوت الاحتياطي. الإيقاف يفتح الأغنية في تطبيقها.';

  @override
  String get playForHeading => 'مدة التشغيل';

  @override
  String get pausesAfter => 'يوقف Quando? الأغنية مؤقتًا بعد هذه المدة بزر الإيقاف المؤقت في الهاتف.';

  @override
  String get backupSoundHeading => 'الصوت الاحتياطي';

  @override
  String get notALink => 'هذا لا يبدو رابطًا.';

  @override
  String songOn(String app) {
    return 'أغنية على $app';
  }

  @override
  String get theWeb => 'الويب';

  @override
  String get pickFromYouTube => 'اختر من YouTube الخاص بي';

  @override
  String get youTubeAndMusic => 'YouTube وYouTube Music';

  @override
  String get youTubeOn => 'متصل · اضغط مطولًا لتسجيل الخروج';

  @override
  String get youTubeSignIn => 'تسجيل الدخول باستخدام Google';

  @override
  String get addSongLinkInstead => 'أضف رابط أغنية بدلًا من ذلك.';

  @override
  String get googleSignInFailed => 'لم يكتمل تسجيل الدخول إلى Google. حاول مجددًا.';

  @override
  String get myYouTube => 'YouTube الخاص بي';

  @override
  String get spotifyDirectOn => 'تشغيل Spotify المباشر مفعّل';

  @override
  String get spotifyDirect => 'تشغيل Spotify المباشر';

  @override
  String get spotifyDirectOnHint => 'مفعّل · انقر للإيقاف';

  @override
  String get spotifyDirectHint => 'يشغّل الأغنية نفسها. يتطلب Premium.';

  @override
  String get spotifyComingSoon => 'قريبًا · يتطلب Premium';

  @override
  String get spotifyFailed => 'لم يتصل Spotify. تأكد من تثبيت تطبيق Spotify وتسجيل الدخول وامتلاك Premium.';

  @override
  String get nameThisSound => 'سمِّ هذا الصوت';

  @override
  String get sounds => 'الأصوات';

  @override
  String get soundsSentence => 'استيقظ على صوتك أو أغنية أو قائمة تشغيل أو راديو مباشر.';

  @override
  String stopTimer(String time) {
    return 'إيقاف · $time';
  }

  @override
  String get record => 'تسجيل';

  @override
  String get addAFile => 'إضافة ملف';

  @override
  String get addSongLinkLong => 'إضافة رابط أغنية (Spotify، Apple Music، YouTube…)';

  @override
  String get musicAppsHeading => 'تطبيقات الموسيقى';

  @override
  String get pickFromSpotify => 'اختر من Spotify الخاص بي';

  @override
  String get yourPlaylistsAndLiked => 'قوائم تشغيلك وأغانيك المفضلة';

  @override
  String get mySpotify => 'Spotify الخاص بي';

  @override
  String get spotifySignInFailed => 'تعذر تسجيل الدخول إلى Spotify.';

  @override
  String get appleMusicNote => 'سيأتي تسجيل الدخول مع نسخة iPhone. أضف رابط أغنية حاليًا.';

  @override
  String noSignInNote(String service) {
    return '$service لا يسمح للتطبيقات الأخرى بتسجيل الدخول. أضف رابط أغنية بدلًا من ذلك.';
  }

  @override
  String get wakeToRadio => 'استيقظ على راديو الإنترنت';

  @override
  String get soundsExplain =>
      'سجّل حتى 5 دقائق، أو أضف ملفًا أو رابط أغنية أو راديو مباشرًا. يرن صوت احتياطي إذا فشل شيء.';

  @override
  String get yourSoundsHeading => 'أصواتك';

  @override
  String playsIn(String app) {
    return 'يعمل في $app';
  }

  @override
  String opensIn(String app) {
    return 'يفتح في $app';
  }

  @override
  String forSpan(String span) {
    return 'لمدة $span';
  }

  @override
  String get defaultLabel => 'الافتراضي';

  @override
  String get radioUnreachable => 'تعذر الوصول إلى قائمة المحطات. تحقق من اتصالك.';

  @override
  String get addStreamAddress => 'إضافة عنوان بث';

  @override
  String get notAStream => 'هذا لا يبدو عنوان بث (يبدأ بـ http).';

  @override
  String get anyGenre => 'أي نوع';

  @override
  String get stationName => 'اسم المحطة';

  @override
  String get closeSearch => 'إغلاق البحث';

  @override
  String get searchByName => 'ابحث بالاسم';

  @override
  String get anywhere => 'في أي مكان';

  @override
  String get noStations => 'لم يُعثر على محطات. جرّب نوعًا أو بلدًا آخر.';

  @override
  String wakeUpTo(String name) {
    return 'استيقظ على $name';
  }

  @override
  String get notQuite => 'ليس تمامًا. حاول مجددًا.';

  @override
  String shabbatStopsItself(int n) {
    return 'وضع السبت: يتوقف وحده بعد $n ثانية. لا حاجة للمس الهاتف.';
  }

  @override
  String get solveToSnooze => 'حلّ للغفوة';

  @override
  String get solveToStop => 'حلّ للإيقاف';

  @override
  String get answer => 'الإجابة';

  @override
  String get snooze => 'غفوة';

  @override
  String get stop => 'إيقاف';

  @override
  String get shakeToSnooze => 'هزّ للغفوة';

  @override
  String get shakeToStop => 'هزّ للإيقاف';

  @override
  String get shakeHard => 'هزّ الهاتف بقوة حتى يمتلئ الشريط.';

  @override
  String get cantShake => 'لا تستطيع الهز؟ حلّ مسألة';

  @override
  String get pairsToSnooze => 'طابق الأزواج للغفوة';

  @override
  String get pairsToStop => 'طابق الأزواج للإيقاف';

  @override
  String get typeToSnooze => 'اكتب هذا للغفوة';

  @override
  String get typeToStop => 'اكتب هذا للإيقاف';

  @override
  String get scanToSnooze => 'امسح رمزك للغفوة';

  @override
  String get scanToStop => 'امسح رمزك للإيقاف';

  @override
  String ringAgainUnless(int n) {
    return 'سأرنّ مجددًا بعد $n دقائق ما لم تنقر أدناه.';
  }

  @override
  String get imUp => 'استيقظت';

  @override
  String snoozeMin(int n) {
    return 'غفوة $n د';
  }

  @override
  String snoozeMinLeft(int n, int left) {
    return 'غفوة $n د · بقي $left';
  }

  @override
  String get noSnoozesLeft => 'لا غفوات متبقية';

  @override
  String get stopThenOpen => 'إيقاف · ثم فتح';

  @override
  String get startingSong => 'جارٍ تشغيل أغنيتك';

  @override
  String wayToStop(String way) {
    return '$way للإيقاف';
  }

  @override
  String wayToSnooze(String way) {
    return '$way للغفوة';
  }

  @override
  String ringsForMore(int n) {
    return 'يرنّ $n ثانية أخرى';
  }

  @override
  String get leftToRing => 'متبقية';

  @override
  String get wayVolumeButtons => 'أزرار الصوت';

  @override
  String get wayShake => 'هزّ الهاتف';

  @override
  String get taskNothing => 'لا شيء';

  @override
  String get taskSum => 'حلّ مسألة';

  @override
  String get taskShake => 'هزّ 30 مرة';

  @override
  String get taskMemory => 'لعبة الذاكرة';

  @override
  String get taskPhrase => 'اكتب عبارة';

  @override
  String get taskScan => 'امسح رمزًا';

  @override
  String get noLimit => 'بلا حد';

  @override
  String upToTimes(int n) {
    return 'حتى $n×';
  }

  @override
  String shorterEachTime(int n) {
    return 'أقصر بـ$n د كل مرة';
  }

  @override
  String autoSnoozeAfter(int n) {
    return 'غفوة تلقائية بعد $n د';
  }

  @override
  String get card => 'بطاقة';

  @override
  String get hiddenCard => 'بطاقة مخفية';

  @override
  String get phrase1 => 'أنا مستيقظ وهذا اليوم لي';

  @override
  String get phrase2 => 'إن لم يكن الآن فمتى';

  @override
  String get phrase3 => 'صباح الخير لي ولكل من أحب';

  @override
  String get phrase4 => 'قدماي على الأرض وقد نهضت';

  @override
  String get phrase5 => 'اليوم أبدأ من جديد';

  @override
  String get notQuiteWords => 'ليس تمامًا، تحقق من كل كلمة.';

  @override
  String get typeItHere => 'اكتبه هنا';

  @override
  String get differentCode => 'هذا رمز مختلف.';

  @override
  String get cameraUnavailable => 'الكاميرا غير متاحة.';

  @override
  String get cantScan => 'لا تستطيع المسح؟ حلّ مسألة';

  @override
  String get saveCodeToScan => 'احفظ رمزًا لمسحه';

  @override
  String get saveCodeHint =>
      'وجّه الكاميرا إلى رمز شريطي أو QR في مكان يجب أن تمشي إليه، مثل علبة في المطبخ أو معجون أسنان في الحمام. لإيقاف المنبه ستمسحه مجددًا.';

  @override
  String get cameraUnavailableSettings => 'الكاميرا غير متاحة. اسمح بالوصول إلى الكاميرا في الإعدادات.';

  @override
  String gentleToGo(int n) {
    return 'استيقاظ لطيف · بقي $n د';
  }

  @override
  String previewBody(String body) {
    return 'معاينة · $body';
  }

  @override
  String snoozedBody(String body) {
    return 'غفوة: $body';
  }

  @override
  String get areYouUp => 'هل استيقظت؟';

  @override
  String get tapImUp => 'انقر “استيقظت” للإيقاف';

  @override
  String get volume => 'مستوى الصوت';

  @override
  String get wakeCheckOn => 'تحقق الاستيقاظ مفعّل';

  @override
  String get stopsAtOnce => 'يتوقف فورًا';

  @override
  String get ringsAgainIfNotUp => 'يرنّ مجددًا إن لم تستيقظ';

  @override
  String get openAppAfter => 'افتح تطبيقًا بعده';

  @override
  String get noTask => 'بلا مهمة';

  @override
  String get codeSaved => 'تم حفظ الرمز';

  @override
  String get tapToSaveDifferent => 'انقر لحفظ رمز آخر';

  @override
  String get controlsHeading => 'عناصر التحكم';

  @override
  String get onScreen => 'على الشاشة';

  @override
  String get taskHeading => 'المهمة';

  @override
  String get none => 'لا شيء';

  @override
  String get snoozeSentence => 'خمس دقائق أخرى؟ اختر المدة وعدد المرات وما المطلوب.';

  @override
  String get settingsHeading => 'الإعدادات';

  @override
  String get snoozeTime => 'مدة الغفوة';

  @override
  String get snoozeTimeHint => 'مدة الغفوة الأولى';

  @override
  String get shortenSnoozes => 'قصّر الغفوات اللاحقة';

  @override
  String get shortenSnoozesHint => 'كل غفوة بعد الأولى أقصر بهذا القدر';

  @override
  String get autoSnooze => 'غفوة تلقائية';

  @override
  String get autoSnoozeHint => 'إن لم تلمسه، يغفو وحده بعد';

  @override
  String get never => 'أبدًا';

  @override
  String get snoozeLimit => 'حد الغفوات';

  @override
  String get snoozeLimitHint => 'كم مرة يمكنك الغفوة';

  @override
  String get unlimited => 'بلا حد';

  @override
  String get useSnoozeFromSettings => 'استخدم الغفوة من الإعدادات';

  @override
  String get stopSentence => 'كيف توقف المنبه وما الذي عليك فعله أولًا.';

  @override
  String get shabbatNoTask => 'في السبت والأعياد تتوقف المنبهات وحدها ولا تطلب مهمة أبدًا.';

  @override
  String get volumeSentence => 'مدى ارتفاع رنينه ومدى لطف وصوله إلى ذلك.';

  @override
  String get openAfterAlarm => 'افتح بعد المنبه';

  @override
  String get pickAnApp => 'اختر تطبيقًا';

  @override
  String get orPasteLink => 'أو الصق رابطًا: https://…';

  @override
  String get useThisLink => 'استخدم هذا الرابط';

  @override
  String get noAppsFound => 'لم يُعثر على تطبيقات.';

  @override
  String get weather => 'الطقس';

  @override
  String get news => 'الأخبار';

  @override
  String get usePhoneVolume => 'استخدم مستوى صوت منبه الهاتف';

  @override
  String get setsPhoneVolume => 'يضبط مستوى صوت منبه الهاتف أثناء الرنين ثم يعيده.';

  @override
  String get fadeInOff => 'بلا تدرّج، الصوت كامل فورًا';

  @override
  String fadeInOver(String span) {
    return 'يعلو خلال $span';
  }

  @override
  String get fadeOutOff => 'بلا تلاشٍ';

  @override
  String fadeOutOver(String span) {
    return 'يخفت في آخر $span';
  }

  @override
  String get fadesExplain =>
      'يحدث التلاشي عندما يتوقف المنبه وحده. إذا كانت المدد أطول من الرنين يُقصَّر كلاهما.';

  @override
  String get soundSoftChime => 'جرس ناعم';

  @override
  String get soundMorningRise => 'إشراقة الصباح';

  @override
  String get soundClassicBeep => 'صفارة كلاسيكية';

  @override
  String get calmCity => 'صباح مدينة هادئ';

  @override
  String get calmBirds => 'طيور الفجر';

  @override
  String get calmWaves => 'أمواج على الشاطئ';

  @override
  String get calmRain => 'مطر خفيف';

  @override
  String get calmStream => 'جدول في الغابة';

  @override
  String get calmWind => 'نسيم لطيف';

  @override
  String get calmFire => 'نار متقدة';

  @override
  String get calmNight => 'ليلة صيف';

  @override
  String get publicDomain => 'ملكية عامة';

  @override
  String get phoneVolume => 'مستوى صوت الهاتف';

  @override
  String fadesIn(String span) {
    return 'يعلو خلال $span';
  }

  @override
  String fadesOut(String span) {
    return 'يخفت خلال $span';
  }

  @override
  String get noFade => 'بلا تدرّج';

  @override
  String minSecShort(int m, int s) {
    return '$m د $s ث';
  }

  @override
  String get happensRings => 'يرنّ';

  @override
  String get happensStopped => 'توقفه';

  @override
  String get happensSnoozed => 'تؤجله';

  @override
  String get happensAutoStopped => 'يتوقف وحده';

  @override
  String get eventLower => 'حدث';

  @override
  String get appTest => 'اختبار Quando?';

  @override
  String get pushoverConnected => 'Pushover متصل';

  @override
  String get webhookConnected => 'الويب هوك متصل';

  @override
  String pushoverSaid(int code, String body) {
    return 'ردّ Pushover بـ $code: $body';
  }

  @override
  String couldNotReachPushover(String error) {
    return 'تعذر الوصول إلى Pushover ($error)';
  }

  @override
  String itAnswered(int code) {
    return 'الرد: $code';
  }

  @override
  String couldNotReachIt(String error) {
    return 'تعذر الوصول ($error)';
  }

  @override
  String get calendarNotAllowed => 'لم يُسمح بالوصول إلى التقويم.';

  @override
  String get playlist => 'قائمة تشغيل';

  @override
  String songCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n أغنية',
      many: '$n أغنية',
      few: '$n أغانٍ',
      two: 'أغنيتان',
      one: 'أغنية واحدة',
    );
    return '$_temp0';
  }

  @override
  String get spotifySaidNo =>
      'رفض Spotify. في لوحة Spotify حدد Web API لـQuando? وأضف حسابك في User Management.';

  @override
  String serviceDidntAnswer(String service, int code) {
    return 'لم يرد $service ($code).';
  }

  @override
  String get youTubeSaidNo => 'رفض YouTube. تأكد أن حساب Google الخاص بك مستخدم تجريبي في مشروع Quando.';

  @override
  String get event => 'حدث';

  @override
  String eventEnds(String title) {
    return '$title (النهاية)';
  }

  @override
  String foundSoundsDevices(int s, int d) {
    return 'تم العثور على $s أصوات و$d أجهزة.';
  }

  @override
  String get sentCheckDevices => 'تم الإرسال. تحقق من أجهزتك الأخرى.';

  @override
  String sentTo(String name) {
    return 'أُرسل إلى $name.';
  }

  @override
  String get zapierHowTo =>
      'في Zapier أنشئ Zap يبدأ بـ “Webhooks by Zapier → Catch Hook”، ثم الصق عنوان URL الخاص به هنا.';

  @override
  String get catchHookUrl => 'عنوان Catch Hook';

  @override
  String get iftttHowTo =>
      'في IFTTT أنشئ applet يبدأ بـ “Webhooks → Receive a web request with a JSON payload”. استخدم اسم الحدث نفسه هنا. مفتاحك على ifttt.com/maker_webhooks/settings.';

  @override
  String get eventName => 'اسم الحدث';

  @override
  String get webhooksKey => 'مفتاح Webhooks';

  @override
  String get webhookHowTo => 'يرسل Quando? طلب JSON POST إلى هذا العنوان.';

  @override
  String get connectionsSentence => 'أبلغ التطبيقات والأجهزة الأخرى عندما يرنّ المنبه أو يتوقف أو يُؤجَّل.';

  @override
  String get pushWhenRings => 'أرسل إشعارًا عندما يرنّ منبه';

  @override
  String get pushWhenRingsHint => 'إلى هواتفك الأخرى أو أجهزتك اللوحية أو ساعتك أو حاسوبك';

  @override
  String get yourUserKey => 'مفتاح المستخدم الخاص بك';

  @override
  String get appToken => 'رمز التطبيق';

  @override
  String get soundAndDevicesHeading => 'الصوت والأجهزة';

  @override
  String get loading => 'جارٍ التحميل…';

  @override
  String get loadFromPushover => 'تحميل من Pushover';

  @override
  String get soundItPlays => 'الصوت الذي يُشغَّل';

  @override
  String get myPushoverDefault => 'الافتراضي في Pushover';

  @override
  String get pushoverOwnSounds => 'تظهر أصواتك الخاصة هنا بعد رفعها إلى pushover.net/sounds.';

  @override
  String get allMyDevices => 'كل أجهزتي';

  @override
  String get pushoverOnThisPhone =>
      'ثبّت تطبيق Pushover على هذا الهاتف أيضًا وسيرنّ هنا بصوت Pushover الخاص بك.';

  @override
  String get priority => 'الأولوية';

  @override
  String get priorityNormal => 'عادية';

  @override
  String get priorityHigh => 'عالية: تتجاوز ساعات الهدوء';

  @override
  String get priorityEmergency => 'طارئة: تتكرر حتى التأكيد';

  @override
  String get sending => 'جارٍ الإرسال…';

  @override
  String get sendATest => 'أرسل تجربة';

  @override
  String get findUserKey => 'اعثر على مفتاح المستخدم';

  @override
  String get makeAppToken => 'أنشئ رمز تطبيق';

  @override
  String get webhooksHeading => 'ZAPIER وIFTTT والويب هوك';

  @override
  String get webhooksExplain =>
      'شغّل أي شيء عندما يرنّ المنبه أو توقفه: أضئ الأنوار، سجّل وقت استيقاظك، راسل أحدًا.';

  @override
  String get sendWhenAlarm => 'أرسل عندما المنبه:';

  @override
  String get pauseOnShabbat => 'إيقاف مؤقت في السبت والأعياد';

  @override
  String get pauseOnShabbatHint => 'لا يُرسل شيء للمنبهات بين إشعال الشموع والهفدالا';

  @override
  String get webhookPayloadNote =>
      'كل رسالة تتضمن: event (ring، stopped، snoozed، auto_stopped)، title، body، time، shabbat وsnoozes. تبقى المفاتيح على هذا الهاتف.';

  @override
  String get today => 'اليوم';

  @override
  String get tomorrow => 'غدًا';

  @override
  String get notAWebAddress => 'هذا لا يبدو عنوان ويب يبدأ بـ https://';

  @override
  String get language => 'اللغة';

  @override
  String get phoneLanguage => 'لغة الهاتف';

  @override
  String get ringQuote => 'إن لم يكن الآن، فمتى؟';

  @override
  String get ringQuoteBy => 'هليل';

  @override
  String get quotesTitle => 'أقوال عن الوقت';

  @override
  String get quotesHint => 'اختر مصادرها. قول لكل جزء من اليوم؛ المس القول لرؤية غيره.';

  @override
  String get quotesOff => 'متوقفة';

  @override
  String get quoteSongs => 'أغانٍ';

  @override
  String get quoteMovies => 'أفلام';

  @override
  String get quoteLiterature => 'كتب وقصائد';

  @override
  String get quoteTanakh => 'التناخ (الكتاب المقدس العبري)';

  @override
  String get quoteSages => 'التلمود والحكماء';

  @override
  String get quoteSpeeches => 'خطب شهيرة';

  @override
  String get quotePhilosophy => 'فلاسفة';

  @override
  String get quoteProverbs => 'أمثال وأقوال';

  @override
  String get quotesAlso => 'اعرض أيضًا';

  @override
  String get quoteCarnaval => 'الكرنفال';

  @override
  String get quoteCarnavalHint => 'أغانٍ وأقوال خلال كرنفال البرازيل';

  @override
  String get quoteNearMe => 'بالقرب مني';

  @override
  String get quoteNearMeHint => 'شعراء ومناسبات المكان الذي أنت فيه، حسب منطقتك الزمنية ومدينة السبت';

  @override
  String get quoteSiddur => 'السيدور (كتاب الصلوات)';

  @override
  String weeklyParasha(String name) {
    return 'البارشاه $name';
  }

  @override
  String poweredBy(String name) {
    return 'بدعم من $name';
  }

  @override
  String get syncTitle => 'مزامنة أجهزتي';

  @override
  String get syncHint => 'سجّل الدخول بحساب Google لتبقى المنبّهات والإعدادات نفسها على جميع أجهزتك.';

  @override
  String syncOn(String email) {
    return 'On · $email';
  }

  @override
  String get syncWorking => 'Connecting…';

  @override
  String get syncNotAllowed => 'This Google account can\'t sync.';

  @override
  String get syncFailed => 'تعذّر الاتصال. اضغط للمحاولة مرة أخرى.';

  @override
  String get syncStop => 'Stop syncing';

  @override
  String get syncNotSetUp => 'المزامنة لم تُعدّ بعد في هذا الإصدار.';

  @override
  String get ringTheseAfterAll => 'اجعلها ترنّ مع ذلك';

  @override
  String skipTheseDay(int n) {
    return 'تخطَّ هذه المنبّهات الـ$n اليوم';
  }

  @override
  String turnOffNamed(String name) {
    return 'إيقاف «$name»';
  }

  @override
  String turnOnNamed(String name) {
    return 'تشغيل «$name»';
  }

  @override
  String turnedOffNamed(String name) {
    return 'تم إيقاف «$name»';
  }

  @override
  String removeTimeFrom(String time, String name) {
    return 'إزالة «$time» من «$name»';
  }

  @override
  String removedTimeFrom(String time, String name) {
    return 'تمت إزالة «$time» من «$name»';
  }

  @override
  String get moveToGroup => 'النقل إلى مجموعة';

  @override
  String inGroupMove(String group) {
    return 'في «$group»، انقل';
  }

  @override
  String movedToGroup(String group) {
    return 'تم النقل إلى «$group»';
  }

  @override
  String deleteNamed(String name) {
    return 'حذف «$name»';
  }

  @override
  String get signInWithGoogle => 'تسجيل الدخول بحساب Google';

  @override
  String get signOut => 'Sign out';

  @override
  String get signInWithEmail => 'تسجيل الدخول بالبريد الإلكتروني';

  @override
  String get signIn => 'Sign in';

  @override
  String get createAccount => 'إنشاء حساب';

  @override
  String get haveAccount => 'لدي حساب';

  @override
  String get forgotPassword => 'نسيت كلمة المرور؟';

  @override
  String get email => 'Email';

  @override
  String get password => 'Password';

  @override
  String get passwordResetSent => 'أرسلنا إليك رابطًا لاختيار كلمة مرور جديدة.';

  @override
  String emailCheckInbox(String email) {
    return 'أرسلنا رابطًا إلى $email. افتحه ثم عد واضغط «أكّدت».';
  }

  @override
  String get emailConfirmed => 'أكّدت';

  @override
  String get emailNotYet => 'لم يتم التأكيد بعد. افتح الرابط في البريد أولًا.';

  @override
  String get emailSendAgain => 'إرسال البريد مرة أخرى';

  @override
  String get emailSentAgain => 'تم الإرسال. تحقّق من صندوق الوارد والرسائل غير المرغوبة.';

  @override
  String get emailInvalid => 'هذا لا يبدو عنوان بريد إلكتروني.';

  @override
  String get emailWrong => 'البريد الإلكتروني أو كلمة المرور غير صحيحة.';

  @override
  String get emailInUse =>
      'يوجد حساب بهذا البريد الإلكتروني بالفعل. سجّل الدخول، أو استخدم Google إذا أنشأته عبر Google.';

  @override
  String get passwordWeak => 'اختر كلمة مرور من 6 أحرف على الأقل.';

  @override
  String get emailNotSwitchedOn => 'تسجيل الدخول بالبريد الإلكتروني غير مفعّل بعد.';

  @override
  String get tooManyTries => 'محاولات كثيرة جدًا. انتظر بضع دقائق.';

  @override
  String get spotifyLibrary => 'Spotify';

  @override
  String get spotifyLibrarySignIn => 'قوائم التشغيل والأغاني المفضلة والبحث';

  @override
  String get spotifyLibraryOn => 'متصل · اضغط مطولًا لتسجيل الخروج';

  @override
  String spotifyLoginError(String reason) {
    return 'لم ينجح تسجيل الدخول إلى Spotify: $reason';
  }

  @override
  String googleSignInError(String reason) {
    return 'لم ينجح تسجيل الدخول إلى Google: $reason';
  }

  @override
  String get searchSongsHint => 'ابحث عن أغانٍ وفنانين وقوائم تشغيل';

  @override
  String nothingFound(String query) {
    return 'لا نتائج لـ «$query».';
  }

  @override
  String get deliveryTitle => 'طريقة التنبيه';

  @override
  String get deliveryLocal => 'صوت محلي';

  @override
  String get deliveryBoth => 'كلاهما';

  @override
  String get deliveryConnect => 'ربط Pushover';

  @override
  String get deliveryLoadFailed => 'تعذر تحميل الأصوات والأجهزة. حاول مجددًا.';

  @override
  String get deliveryBothHint => 'يعمل الصوت المحلي حتى عند تعطل Pushover.';

  @override
  String get deliveryPushHint => 'Pushover فقط. يجب أن يكون هذا الجهاز متصلًا عند التنبيه.';

  @override
  String get deliveryFallback => 'يبقى الصوت المحلي عند قطع اتصال Pushover أو إيقافه مؤقتًا.';

  @override
  String get deliveryReset => 'استخدام الإعدادات الحالية';

  @override
  String get beforeShabbat => 'قبل السبت';

  @override
  String get preparationReminders => 'تذكيرات التحضير';

  @override
  String get skipThisWeek => 'تخطَّ هذا الأسبوع';

  @override
  String get restoreThisWeek => 'استعادة هذا الأسبوع';

  @override
  String get allAlarms => 'All alarms';

  @override
  String get timesAndSound => 'الأوقات والصوت';

  @override
  String get changeCity => 'Change city';

  @override
  String get useMyLocation => 'استخدام موقعي';

  @override
  String get locationUnavailable => 'الموقع غير متاح مؤقتًا. حاول مرة أخرى أو اختر مدينة.';

  @override
  String get locationReview => 'تأكيد هذا الموقع';

  @override
  String get locationDeviceOnly =>
      'هذا الموقع محفوظ على هذا الجهاز فقط. تحقّق من المنطقة الزمنية وإعداد إسرائيل قبل استخدام هذه الأوقات.';

  @override
  String timesIn(String city, String zone) {
    return '$city · $zone · توقيت المدينة';
  }

  @override
  String get preparationOff => 'تذكيرات التحضير متوقفة. الهفدالا والمنبّهات العادية لا تتغير.';

  @override
  String get preparationSkipped => 'تذكيرات التحضير متخطّاة هذا الأسبوع. إعداداتك الأسبوعية محفوظة.';

  @override
  String get shabbatControls => 'عناصر التحكم في السبت';

  @override
  String get duringAfterShabbat => 'أثناء السبت / بعده';

  @override
  String locationCoordinates(String latitude, String longitude) {
    return 'خط العرض $latitude · خط الطول $longitude';
  }

  @override
  String get currentLocation => 'الموقع الحالي';

  @override
  String get testPushoverSound => 'اختبار الصوت على Pushover';

  @override
  String get pushoverSoundTestHint =>
      'يشغّل الصوت المحدد على أجهزة Pushover التي اخترتها. تبقى إعدادات الصمت وساعات الهدوء سارية.';

  @override
  String get pushoverShareDevices => 'مشاركة بيانات الاعتماد مع أجهزتي';

  @override
  String get pushoverShareHint =>
      'يمكن لمفتاح مستخدم Pushover ورمز التطبيق أن يتبعا حسابك المسجَّل دخوله في Quando? وMatai?.';

  @override
  String get pushoverShareQueued => 'بيانات الاعتماد في قائمة الانتظار لأجهزتك المسجَّل دخولها.';

  @override
  String get pushoverShareSignIn =>
      'سجّل الدخول إلى حساب التطبيق نفسه على كل جهاز لمشاركة بيانات اعتماد Pushover.';

  @override
  String get smartHomeHeading => 'Smart home';

  @override
  String get smartHomeHint => 'شغّل مشاهد Tuya مباشرة، أو اربط أتمتة Home Assistant أو Node-RED الخاصة بك.';

  @override
  String get shareServices => 'مشاركة اتصالات الخدمات';

  @override
  String get shareServicesHint =>
      'استخدم حساب التطبيق نفسه على أجهزتك لمشاركة اتصالات Pushover وTuya ومكتبة Spotify والأتمتة. قد يظل YouTube وأذونات الجهاز بحاجة إلى موافقة على كل جهاز.';

  @override
  String get tuyaSetupHint =>
      'استخدم مشروع مطوّر Tuya المرتبط. أدخل مركز البيانات وAccess ID وAccess Secret وUID الظاهر ضمن «Link App Account». لا حاجة إلى Home Assistant.';

  @override
  String get tuyaDataCenter => 'Data center';

  @override
  String get tuyaUserId => 'UID الحساب المرتبط';

  @override
  String get tuyaAccessId => 'Access ID / Client ID';

  @override
  String get tuyaAccessSecret => 'Access Secret / Client Secret';

  @override
  String get tuyaLoadScenes => 'Load scenes';

  @override
  String get tuyaNoScenes =>
      'لم يتم العثور على مشاهد Tap-to-Run متاحة. تحقّق من الحساب المرتبط ومركز البيانات وأذونات واجهة برمجة المشاهد.';

  @override
  String get tuyaRunNow => 'تشغيل المشهد الآن';

  @override
  String get tuyaRunConfirm => 'تشغيل هذا المشهد على أجهزة Tuya الآن؟';

  @override
  String get tuyaSent => 'قبلت Tuya أمر المشهد. تحقّق من أجهزتك.';

  @override
  String get tuyaFailed =>
      'تعذّر على Tuya إكمال الطلب. تحقّق من أذونات المشروع ومركز البيانات والاشتراك. الخطأ:';

  @override
  String get tuyaAlarmScene => 'مشهد Tuya عند رنين هذا المنبّه';

  @override
  String get homeAssistantHowTo =>
      'أنشئ أتمتة في Home Assistant بمشغّل Webhook يقبل POST وJSON. الصق عنوانها هنا. استخدم حدث المنبّه (ring أو stopped أو snoozed أو auto_stopped) لاختيار إجراءاتك. تصل هذه الوصلة إلى الأجهزة الجديدة وهي متوقفة.';

  @override
  String get nodeRedHowTo =>
      'استخدم عقدة HTTP In في Node-RED تقبل POST، ثم الأتمتة الخاصة بك وعقدة HTTP Response. الصق نقطة النهاية هنا. تدعم الخدمة محاور HTTP المحلية ونقاط نهاية HTTPS.';

  @override
  String get smartHomeConnect => 'ربط خدمة منزل ذكي';

  @override
  String get automationTestHint => 'يؤدي الاختبار إلى تشغيل الأتمتة المتصلة فورًا.';

  @override
  String get smartHomeDeviceOn => 'تشغيل إجراءات منبّهات المنزل الذكي على هذا الجهاز';

  @override
  String get smartHomeDeviceHint =>
      'اختر جهازًا واحدًا لتشغيل أتمتتك. الاتصالات مشتركة؛ هذا المفتاح خاص بهذا الجهاز.';

  @override
  String get smartHomeDeviceOff =>
      'إجراءات المنبّه متوقفة على هذا الجهاز. فعّلها من الاتصالات؛ تظل اختبارات المشاهد اليدوية تعمل.';

  @override
  String get homeDisplay => 'Home display';

  @override
  String get skyDay => 'Day';

  @override
  String get skyDayNight => 'Day + night';

  @override
  String get showMoonPhase => 'Moon phase';

  @override
  String get weatherLabel => 'Weather';

  @override
  String get skyLabel => 'Sky';

  @override
  String get weatherSwipeHint => 'مرّر بين السماء والطقس';

  @override
  String get parashaHeading => 'البراشا الأسبوعية';

  @override
  String get dailyStudyHeading => 'التعلّم اليومي';

  @override
  String get courseDaf => 'Daf Yomi';

  @override
  String get courseRambam1 => 'الرمبام · فصل واحد يوميًا';

  @override
  String get courseRambam3 => 'الرمبام · 3 فصول يوميًا';

  @override
  String get courseMitzvot => 'Sefer HaMitzvot';

  @override
  String get courseMishnah => 'Mishnah Yomit';

  @override
  String get courseNach => 'Nach Yomi';

  @override
  String get moonriseLabel => 'Moonrise';

  @override
  String get moonsetLabel => 'Moonset';

  @override
  String get nightfallLabel => 'Nightfall';

  @override
  String get moonAlwaysUp => 'القمر فوق الأفق طوال اليوم';

  @override
  String get moonAlwaysDown => 'القمر تحت الأفق طوال اليوم';

  @override
  String get noRiseToday => 'لا شروق اليوم';

  @override
  String get noSetToday => 'No set today';

  @override
  String get moonNew => 'New moon';

  @override
  String get moonWaxingCrescent => 'هلال متزايد';

  @override
  String get moonFirstQuarter => 'التربيع الأول';

  @override
  String get moonWaxingGibbous => 'أحدب متزايد';

  @override
  String get moonFull => 'Full moon';

  @override
  String get moonWaningGibbous => 'أحدب متناقص';

  @override
  String get moonLastQuarter => 'Last quarter';

  @override
  String get moonWaningCrescent => 'هلال متناقص';

  @override
  String get moonIlluminated => 'illuminated';

  @override
  String get weatherClear => 'Clear';

  @override
  String get weatherClouds => 'Cloudy';

  @override
  String get weatherRain => 'Rain';

  @override
  String get weatherSnow => 'Snow / sleet';

  @override
  String get weatherFog => 'Fog';

  @override
  String get weatherThunder => 'عواصف رعدية';

  @override
  String get weatherUnavailable => 'الطقس غير متاح مؤقتًا';

  @override
  String get weatherCached => 'توقعات محفوظة';

  @override
  String get weatherUpdated => 'Updated';

  @override
  String get weatherForecast => 'Forecast';

  @override
  String get weatherThunderExpected => 'عواصف رعدية متوقعة';

  @override
  String get learningUnavailable => 'اتصل لتحميل جدول التعلّم لهذا الشهر';

  @override
  String get festivalReading => 'قراءة التوراة للعيد';

  @override
  String get learningCalendarSource => 'تقويم التعلّم · Hebcal · CC BY 4.0';

  @override
  String get weatherSource => 'التوقعات · MET Norway · CC BY 4.0';

  @override
  String get weatherConsent => 'الطقس للمدينة التي اخترتها. يستخدم إحداثيات مقرّبة مع MET Norway.';

  @override
  String get learningConsent => 'تُحمَّل جداول دراسة الرمبام وغيرها من Hebcal وتُحفظ للاستخدام دون اتصال.';

  @override
  String get homeRefresh => 'Refresh';

  @override
  String get skyTimezone => 'My timezone';

  @override
  String get skyShabbat => 'Shabbat city';

  @override
  String get skyReferenceCity => 'مدينة مرجعية للمنطقة الزمنية';

  @override
  String get skyChooseCity => 'اختر مدينة السماء';

  @override
  String get skyCityExplain =>
      'تستخدم الشمس والقمر إحداثيات هذه المدينة. تبقى مدينة السبت والمنطقة الزمنية للمنبّهات كما اخترتها.';

  @override
  String get skySun => 'Sun today';

  @override
  String get skyMoon => 'Moon today';

  @override
  String get moonAboveHorizon => 'القمر فوق الأفق';

  @override
  String get moonBelowHorizon => 'القمر تحت الأفق';

  @override
  String get moonNextNew => 'المحاق التالي';

  @override
  String get moonNextFull => 'البدر التالي';

  @override
  String get locationServicesOff => 'خدمات الموقع متوقفة. شغّلها من الإعدادات أو اختر مدينة.';

  @override
  String get locationDenied => 'تم رفض الوصول إلى الموقع. اسمح به من الإعدادات أو اختر مدينة.';

  @override
  String get locationTimedOut =>
      'لم يتحدد الموقع بعد. على جهاز Mac أبقِ Wi-Fi مفعّلًا وحاول مرة أخرى، أو اختر مدينة.';

  @override
  String get locationTimeZoneUnavailable =>
      'استخدم مدينة في المنطقة الزمنية المحددة، أو اتبع المنطقة الزمنية لجهازك قبل استخدام الموقع.';

  @override
  String get locationSettings => 'فتح إعدادات الموقع';

  @override
  String get locationLooking => 'جارٍ تحديد الموقع…';

  @override
  String get skyMoonDisplay => 'عرض القمر: الشروق والغروب والطور';

  @override
  String get tuyaConsumerPending =>
      'تسجيل الدخول بالحساب غير متاح في هذا الإصدار بعد. إذا كان لديك مشروع مطوّر Tuya، فاستخدم الإعداد المتقدم.';

  @override
  String get tuyaAdvanced => 'الإعداد المتقدم';

  @override
  String get tuyaSignInTitle => 'سجّل الدخول بحساب Smart Life';

  @override
  String get tuyaSignInHint =>
      'استخدم الدولة والبريد الإلكتروني أو الهاتف وكلمة المرور نفسها كما في تطبيق Smart Life أو Tuya Smart. يجب أن يكون الحساب مرتبطًا بمشروع Tuya الخاص بك. تُرسل كلمة المرور إلى Tuya فقط ولا تُحفظ أبدًا.';

  @override
  String get tuyaCountryCode => 'رمز الدولة (البرازيل 55، الولايات المتحدة 1)';

  @override
  String get tuyaAccount => 'بريد Smart Life أو هاتفه';

  @override
  String get tuyaPassword => 'كلمة مرور Smart Life';

  @override
  String get tuyaSignIn => 'سجّل الدخول وحمّل المشاهد';

  @override
  String get tuyaRelayUrl => 'عنوان مرحّل Tuya الخاص بـ Quando ‏(https)';

  @override
  String get tuyaRelayHint =>
      'استخدم الدولة والبريد الإلكتروني أو الهاتف وكلمة المرور لحساب Smart Life أو Tuya Smart. تُرسل مرة واحدة إلى مرحّل Tuya الخاص بـ Quando ولا تُحفظ. يجب أن تكون مسجّل الدخول إلى حساب Quando.';

  @override
  String get tuyaGoogleHint =>
      'هل تدخل إلى Smart Life عبر Google أو Apple؟ في Smart Life اضغط «نسيت كلمة المرور» لتعيين كلمة مرور ثم استخدمها هنا.';

  @override
  String get tuyaLinked => 'تم ربط حساب Smart Life';

  @override
  String get tuyaUnlink => 'إلغاء الربط';

  @override
  String get tuyaNeedsAccount => 'سجّل الدخول أولًا إلى حساب Quando من الإعدادات.';

  @override
  String get roshHodeshHeading => 'Rosh Hodesh';

  @override
  String get roshHodeshExplain => 'يعرض في الرئيسية اليوم الأول أو اليومين الأولين من الشهر العبري القادم.';

  @override
  String get roshHodeshNext => 'رأس الشهر القادم';

  @override
  String get roshHodeshBegins => 'يبدأ عند الغروب في';

  @override
  String get openParashaSefaria => 'اقرأ هذا المقطع من التوراة على Sefaria';

  @override
  String get skyMyLocation => 'My location';

  @override
  String get skyLocationLocalTimes =>
      'تستخدم أوقات السماء المنطقة الزمنية لهذا الموقع. لا تتغير المنطقة الزمنية للمنبّهات ولا مدينة السبت. محفوظ على هذا الجهاز فقط.';

  @override
  String get musicRingDurationHint => 'يتبع التشغيل مدة رنين هذا المنبّه ويتوقف عند الإيقاف أو الغفوة.';

  @override
  String get musicBackupPlaying => 'تعذّر بدء الموسيقى. يعمل صوت المنبّه المحلي.';

  @override
  String desktopMusicConnect(String service) {
    return 'اربط تطبيق $service';
  }

  @override
  String desktopMusicOn(String service) {
    return 'متصل بـ $service · اضغط مطولًا لقطع الاتصال';
  }

  @override
  String get musicSongs => 'الأغاني';

  @override
  String get noMusicSongs => 'لم يتم العثور على أغانٍ في مكتبة الموسيقى.';

  @override
  String serviceConnectUnavailable(String service) {
    return 'أضف رابط $service · يُفتح بعد المنبه';
  }

  @override
  String get soundCloudWidgetNote => 'أضف رابطًا عامًا';

  @override
  String get youtubePlayerHint =>
      'يشغّل YouTube الفيديو في مشغّل ظاهر. إذا أُخفي أو تعذّر التشغيل، يستمر المنبّه المحلي.';

  @override
  String get musicPreviewFailed => 'تعذّر تشغيل هذا الصوت. تحقّق من الاتصال أو جرّب مقطعاً أو محطة أخرى.';

  @override
  String get skyMoonPhase => 'طور القمر';

  @override
  String get skyMoonDetailsDisplay => 'إضافة صفحة طور القمر';

  @override
  String get skyMoonDetailsHint => 'اسحب إليها أو اضغط على بطاقة القمر في أي وقت';

  @override
  String get moonRises => 'الشروق';

  @override
  String get moonSets => 'الغروب';

  @override
  String moonLunarDay(int day) {
    return 'اليوم $day من 29.5 في هذا الشهر القمري';
  }

  @override
  String get moonDetailsOpen => 'فتح طور القمر';

  @override
  String get musicPlaylists => 'قوائم الموسيقى';

  @override
  String get videoPlaylists => 'قوائم الفيديو';

  @override
  String get likedVideos => 'الفيديوهات المفضلة';

  @override
  String get wholePlaylist => 'استيقظ على القائمة كلها';

  @override
  String get noSongsInPlaylist => 'لا توجد أغانٍ يمكن تشغيلها هنا.';

  @override
  String get hebrewNamesHeading => 'طريقة كتابة أسماء البرشاه والأشهر';

  @override
  String get hebrewNamesIsraeli => 'إسرائيلية';

  @override
  String get hebrewNamesAshkenazi => 'أشكنازية';

  @override
  String pickFromService(String service) {
    return 'اختر من $service الخاص بي';
  }

  @override
  String get weatherTonight => 'الليلة';

  @override
  String get weatherTomorrowMorning => 'صباح الغد';

  @override
  String weatherUntilAbout(String time) {
    return 'حتى نحو $time';
  }

  @override
  String get weatherSunBehindClouds => 'الشمس خلف الغيوم';

  @override
  String get keysLockTitle => 'المفاتيح على أجهزتك';

  @override
  String get keysLockOff =>
      'تبقى مفاتيح خدماتك على هذا الجهاز. اختر عبارة مزامنة لإرسالها مشفّرة إلى أجهزتك الأخرى.';

  @override
  String get keysLockOn =>
      'تُشفَّر مفاتيح خدماتك بعبارة المزامنة قبل أن تغادر هذا الجهاز. لا يستطيع أحد غيرك قراءتها، ولا حتى Google.';

  @override
  String get keysLockWaiting => 'وصلت إلى هنا مفاتيح من جهازك الآخر وهي مقفلة. اكتب عبارة المزامنة لفتحها.';

  @override
  String get keysSetPassphrase => 'اختيار العبارة';

  @override
  String get keysChangePassphrase => 'تغيير العبارة';

  @override
  String get keysUnlock => 'فتح المفاتيح';

  @override
  String get keysStartOver => 'نسيتها؟ ابدأ من جديد';

  @override
  String get keysStartOverHint =>
      'البدء من جديد يرسل مفاتيح هذا الجهاز بعبارة جديدة. ستطلب أجهزتك الأخرى العبارة الجديدة.';

  @override
  String get keysPassphrase => 'عبارة المزامنة';

  @override
  String get keysPassphraseAgain => 'اكتبها مرة أخرى';

  @override
  String keysPassphraseShort(int count) {
    return 'استخدم $count أحرف على الأقل.';
  }

  @override
  String get keysPassphraseMismatch => 'العبارتان غير متطابقتين.';

  @override
  String get keysPassphraseWrong => 'هذه العبارة لا تفتح هذه المفاتيح.';

  @override
  String get keysPassphraseNote => 'دوّنها: إن نسيتها فلا أحد يستطيع استعادتها، وستكتب مفاتيحك من جديد.';

  @override
  String get keysShareNeedsPassphrase => 'اختر أولًا عبارة مزامنة من قسم المفاتيح على أجهزتك.';

  @override
  String get settingsAlarmDefaults => 'الإعدادات الافتراضية للمنبّهات';

  @override
  String get settingsPlacesTime => 'الأماكن والوقت';

  @override
  String get settingsLook => 'المظهر واللغة والاقتباسات';

  @override
  String get settingsAbout => 'About';

  @override
  String get defaultForNewAlarms => 'الافتراضي للمنبّهات الجديدة';

  @override
  String get preview => 'Preview';

  @override
  String atClock(String time) {
    return 'at $time';
  }

  @override
  String get connectACalendar => 'ربط تقويم';

  @override
  String get newFromReadyMade => 'من قالب جاهز';

  @override
  String get newFromReadyMadeHint => 'الشروق والغروب ومنبّهات أخرى مُعدّة لك مسبقًا';

  @override
  String get calendarSourcesIntro =>
      'يستطيع Quando? أن يرنّ قبل الأحداث وبعدها في تقويماتك. اختر من أين تأتي.';

  @override
  String get deviceCalendarsHeading => 'على هذا الجهاز';

  @override
  String get deviceCalendarsTitle => 'تطبيق التقويم في هذا الجهاز';

  @override
  String get deviceCalendarsHint =>
      'كل الحسابات عليه: Google وSamsung وOutlook وiCloud والتقويمات المحفوظة هنا فقط.';

  @override
  String get googleCalendarHeading => 'تقويم Google';

  @override
  String get googleCalendarSignIn =>
      'سجّل الدخول بحساب Google لقراءة تقويماتك من Google مباشرة، حتى لو لم يكن حسابك على هذا الجهاز.';

  @override
  String googleCalendarSignedIn(String email) {
    return 'تم تسجيل الدخول باسم $email';
  }

  @override
  String get googleCalendarSignOut => 'تسجيل الخروج';

  @override
  String get googleCalendarNotHere =>
      'تسجيل الدخول بحساب Google غير متاح بعد على هذا الجهاز. أضف حساب Google من إعدادات الجهاز (التقويم › الحسابات) وستظهر تقويماته ضمن هذا الجهاز.';

  @override
  String get googleCalendarUnreachable =>
      'تعذّر الوصول إلى تقويم Google الآن. المنبّهات المضبوطة منه ما زالت ترنّ.';

  @override
  String get googleCalendarTwiceHint =>
      'التقويمات التي يعرضها هذا الجهاز من حساب Google نفسه تبدأ مطفأة، كي لا يرنّ شيء مرتين.';

  @override
  String get timersTitle => 'المؤقتات';

  @override
  String get timerStopwatch => 'ساعة إيقاف';

  @override
  String get timerCountdown => 'مؤقت';

  @override
  String get timerSequence => 'استعد';

  @override
  String get timerStopwatchSub => 'عدّ تصاعدي مع اللفات';

  @override
  String get timerCountdownSub => 'عدّ تنازلي، يرنّ عند الصفر';

  @override
  String get timerSequenceSub => 'انطلاق وعلامات منطوقة';

  @override
  String get timerStart => 'ابدأ';

  @override
  String get timerPause => 'إيقاف مؤقت';

  @override
  String get timerResume => 'استئناف';

  @override
  String get timerReset => 'إعادة ضبط';

  @override
  String get timerLap => 'لفة';

  @override
  String get timerTimesUp => 'انتهى الوقت';

  @override
  String get timerSetTime => 'اضبط الوقت';

  @override
  String get timerMinutes => 'دقائق';

  @override
  String get timerSeconds => 'ثوانٍ';

  @override
  String get seqOnYourMarks => 'استعدوا';

  @override
  String get seqGetSet => 'جاهزون';

  @override
  String get seqGo => 'انطلق!';

  @override
  String get seqFinish => 'انتهى الوقت!';

  @override
  String get seqReady => 'جاهز';

  @override
  String get seqSettings => 'الإعدادات';

  @override
  String get seqStartCalls => 'النداءات قبل الانطلاق';

  @override
  String get seqStartCallsHelp => 'تُقال بصوت عالٍ قبل «انطلق»، وتُعدّ تنازليًا من لحظة الانطلاق.';

  @override
  String seqCallBefore(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'قبل $n ثانية',
      many: 'قبل $n ثانية',
      few: 'قبل $n ثوانٍ',
      two: 'قبل ثانيتين',
      one: 'قبل ثانية',
    );
    return '$_temp0';
  }

  @override
  String get seqAddCall => 'أضف نداءً';

  @override
  String get seqCallText => 'ماذا يُقال';

  @override
  String get seqGoText => 'عند البداية، قل';

  @override
  String get seqFinishText => 'عند النهاية، قل';

  @override
  String get seqLength => 'المدة';

  @override
  String get seqNoLimit => 'بلا حد';

  @override
  String get seqSayEvery => 'انطق الوقت كل';

  @override
  String get seqOff => 'إيقاف';

  @override
  String seqEverySeconds(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n ثانية',
      many: '$n ثانية',
      few: '$n ثوانٍ',
      two: 'ثانيتان',
      one: 'ثانية',
    );
    return '$_temp0';
  }

  @override
  String seqEveryMinutes(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n دقيقة',
      many: '$n دقيقة',
      few: '$n دقائق',
      two: 'دقيقتان',
      one: 'دقيقة',
    );
    return '$_temp0';
  }

  @override
  String get seqFinalCount => 'عدّ تنازلي للأخيرة';

  @override
  String get seqMarks => 'علاماتك';

  @override
  String get seqAddMark => 'أضف علامة';

  @override
  String seqMarkAt(String time) {
    return 'عند $time';
  }

  @override
  String get seqSpeak => 'تحدّث بصوت عالٍ';

  @override
  String get seqBeeps => 'صفير واهتزاز';

  @override
  String get seqSayRemaining => 'انطق الوقت المتبقي لا المنقضي';

  @override
  String get seqPresets => 'إعدادات جاهزة';

  @override
  String get seqPresetRace => 'انطلاق سباق';

  @override
  String get seqPresetSprint => 'جهد 30 ثانية';

  @override
  String get seqPresetRound => 'جولة دقيقة';

  @override
  String get seqHintNoLimit => 'بعد «انطلق» يعدّ تصاعديًا حتى توقفه.';

  @override
  String get seqHintLength => 'بعد «انطلق» يعدّ تنازليًا حتى الصفر.';

  @override
  String get seqWords => 'كلمات';

  @override
  String get homeEdit => 'Arrange home';

  @override
  String get homeEditHint => 'اسحب المقبض لنقل بطاقة أو طيّها أو تغيير حجمها.';

  @override
  String get homeReset => 'Reset layout';

  @override
  String get homeMove => 'Move';

  @override
  String get homeExpand => 'Show';

  @override
  String get homeCollapse => 'Fold';

  @override
  String get homeSize => 'Size';

  @override
  String get homeBlockClock => 'CLOCK';

  @override
  String get homeBlockSky => 'الشمس والقمر والطقس';

  @override
  String get homeBlockQuick => 'QUICK ALARMS';

  @override
  String get homeBlockShabbat => 'السبت والأعياد';

  @override
  String get homePlaceTitle => 'مدينة السماء';

  @override
  String nextAlarmLine(String title, String time) {
    return 'المنبّه التالي · $title $time';
  }

  @override
  String get showAllAlarms => 'عرض كل الأيام';

  @override
  String get noAlarmsThatDay => 'لا شيء يرنّ في هذا اليوم';

  @override
  String get homeClockSize => 'الساعة في الشاشة الرئيسية';

  @override
  String get sizeSmall => 'صغير';

  @override
  String get sizeMedium => 'متوسط';

  @override
  String get sizeLarge => 'كبير';

  @override
  String get homeLayout => 'تخطيط الشاشة الرئيسية';

  @override
  String get homeLayoutClassic => 'كلاسيكي';

  @override
  String get homeLayoutCards => 'بطاقات';

  @override
  String get homeCardsHint => 'اسحب بطاقة لنقلها. اسحب حافتها أو زاويتها لتغيير حجمها، أو اختر حجمًا.';

  @override
  String get homeAddCard => 'إضافة بطاقة';

  @override
  String get homeOnHome => 'على الشاشة';

  @override
  String get homeRemoveCard => 'إزالة';

  @override
  String get cardNext => 'المنبه التالي';

  @override
  String get cardClock => 'الساعة والتاريخ';

  @override
  String get cardSky => 'الشمس والقمر والطقس';

  @override
  String get cardMoon => 'القمر';

  @override
  String get cardWeather => 'الطقس';

  @override
  String get cardSkyLiving => 'Living sky';

  @override
  String get cardSkyBand => 'Horizon band';

  @override
  String get cardSkyRing => 'Day ring';

  @override
  String get cardSkyTimeline => 'Timeline';

  @override
  String get cardAlarms => 'منبهاتك';

  @override
  String get cardQuick => 'منبهات سريعة';

  @override
  String get cardTools => 'ساعة إيقاف وعد تنازلي واستعد';

  @override
  String get cardWorld => 'ساعات العالم';

  @override
  String get cardWeek => 'هذا الأسبوع';

  @override
  String get cardShabbat => 'السبت والأعياد';

  @override
  String get ringAtEventReminders => 'رنّ عند تذكيرات الحدث نفسه';

  @override
  String get ringAtEventRemindersHint => 'تذكيرات تطبيق التقويم ترنّ هنا كمنبّهات عالية بصوت هذا المنبّه.';

  @override
  String get atEventReminders => 'عند تذكيرات الحدث';

  @override
  String get everyEventReminderLoud => 'رنّ بصوت عالٍ عند تذكيرات كل حدث';

  @override
  String get loudNotificationsHeading => 'إشعارات تقويم عالية';

  @override
  String get loudNotificationsTitle => 'اجعل إشعارات التقويم عالية';

  @override
  String get loudNotificationsHint =>
      'عندما يعرض تطبيق تقويم تذكيرًا، يرنّه Quando? كمنبّه حتى والهاتف صامت.';

  @override
  String get loudNotificationsDisclosureTitle => 'السماح لـ Quando? بقراءة إشعارات التقويم؟';

  @override
  String get loudNotificationsDisclosure =>
      'لكي يرنّ تذكيرات التقويم بصوت عالٍ، يحتاج Quando? إلى الوصول إلى الإشعارات. ينظر فقط في إشعارات تطبيقات التقويم التي تختارها، ويقرأ عنوانها ونصها على هذا الهاتف لعرضهما على المنبّه، ولا يحفظها أو يرسلها إلى أي مكان. يمكنك إيقاف ذلك في أي وقت.';

  @override
  String get loudNotificationsAgree => 'موافقة ومتابعة';

  @override
  String get loudNotificationsNoAccess => 'الوصول إلى الإشعارات متوقف. فعّل Quando? في القائمة التي تُفتح.';

  @override
  String get loudNotificationsAllow => 'سماح';

  @override
  String get loudNotificationsNoApps => 'لم يُعثر على تطبيق تقويم مدعوم على هذا الهاتف.';

  @override
  String get loudNotificationsTwiceNote => 'الأحداث التي لها منبّه تقويم في Quando? ترنّ مرة واحدة فقط.';

  @override
  String get loudNotificationsShabbatNote => 'صامت أثناء السبت والأعياد.';

  @override
  String get busyMode => 'وضع مشغول';

  @override
  String get busyModeSubtitle => 'عدم الإزعاج والردود التلقائية أثناء انشغالك';

  @override
  String get busyIntro =>
      'أثناء انشغالك يمكن لـ Quando? أن يُسكت الهاتف ويرد على الرسائل نيابة عنك. المنبّهات تظل ترنّ.';

  @override
  String get busyIosFocus =>
      'على iPhone وiPad لا تستطيع التطبيقات تشغيل وضع التركيز أو الرد على الرسائل. في تطبيق الاختصارات أضف أتمتة «عند فتح Quando?» أو في وقت محدد تشغّل وضع تركيز، واضبطه للرد التلقائي.';

  @override
  String get busyWhileHeading => 'أثناء انشغالك';

  @override
  String get busyDnd => 'عدم الإزعاج';

  @override
  String get busyDndHint =>
      'الأولوية فقط: المكالمات والرسائل صامتة والمنبّهات ترنّ. يعود كل شيء بعد الانتهاء.';

  @override
  String get busyDndNoAccess => 'لا يُسمح لـ Quando? بعد بتغيير عدم الإزعاج.';

  @override
  String get busyReplies => 'الرد على الرسائل';

  @override
  String get busyRepliesHint => 'مرة لكل شخص، بنصك، عبر زر الرد في التطبيق نفسه. أندرويد فقط.';

  @override
  String get busyRepliesDisclosureTitle => 'السماح لـ Quando? بالرد على الرسائل؟';

  @override
  String get busyRepliesDisclosure =>
      'للرد نيابة عنك يحتاج Quando? إلى الوصول إلى الإشعارات. فقط أثناء انشغالك، ينظر في إشعارات الرسائل من التطبيقات التي تختارها، ويقرأ اسم المرسل على هذا الهاتف، ويرسل نصك مرة واحدة عبر زر الرد في التطبيق نفسه. لا تُحفظ الرسائل ولا تُرسل إلى أي مكان آخر. تُتخطى المجموعات ما لم تسمح بها.';

  @override
  String get busyReplyText => 'ردك';

  @override
  String busyReplyTextHint(String until) {
    return '$until يصبح وقت انتهاء وضع مشغول.';
  }

  @override
  String busyReplyDefault(String until) {
    return 'أنا مشغول الآن وسأرد بعد $until.';
  }

  @override
  String get busyGroups => 'الرد في المجموعات أيضًا';

  @override
  String get busyGroupsHint => 'متوقف: لا يُرد على المجموعات أبدًا.';

  @override
  String get busyRepliesOnShabbat => 'الرد أثناء السبت والأعياد';

  @override
  String get busyAskRabbi => 'متوقف افتراضيًا. اسأل حاخامك قبل تشغيله للسبت.';

  @override
  String get busyWhenHeading => 'متى تكون مشغولًا';

  @override
  String get busyWhenHint => 'شغّل «مشغول أثناء هذه الأحداث» في منبّه تقويم، أو «مشغول بعد الرنين» في منبّه.';

  @override
  String get busyDuringLock => 'مشغول أثناء تشغيل وضع القفل';

  @override
  String get busyNoneComing => 'لا انشغال في الأيام السبعة القادمة.';

  @override
  String get busyDuringEvents => 'مشغول أثناء هذه الأحداث';

  @override
  String get busyDuringEventsHint => 'وضع مشغول من بداية كل حدث إلى نهايته.';

  @override
  String get busySettings => 'إعدادات وضع مشغول';

  @override
  String get busyAfterRing => 'مشغول بعد الرنين';

  @override
  String get busyAfterRingHint => 'عدم الإزعاج وردود تلقائية لفترة، مثل تمرين أو قيلولة.';

  @override
  String get shareCard => 'شارك صباحك';

  @override
  String get shareCardSubtitle => 'سماء اليوم واقتباسه أو صورتك، للقصص والحالة';

  @override
  String get shareAppMissing => 'هذا التطبيق غير موجود على الهاتف.';

  @override
  String get shareAsIs => 'شاركه كما هو';

  @override
  String get shareTapQuote => 'اضغط على الاقتباس لتغييره.';

  @override
  String get shareStory => 'قصة';

  @override
  String get shareSquare => 'مربع';

  @override
  String get shareYourWords => 'كلماتك الخاصة (اختياري)';

  @override
  String get shareYourWordsHint => 'بدلًا من اقتباس اليوم';

  @override
  String get shareYourPhoto => 'صورتك';

  @override
  String get shareOtherPhoto => 'صورة أخرى';

  @override
  String get shareSkyBack => 'سماء اليوم بدلًا منها';

  @override
  String get shareYourVideo => 'الفيديو الخاص بك';

  @override
  String get shareInstagramStory => 'قصص إنستغرام';

  @override
  String get shareWhatsApp => 'واتساب: الحالة أو محادثة';

  @override
  String get shareMore => 'تطبيقات أخرى';

  @override
  String get shareYouPost => 'يفتح Quando? التطبيق وبطاقتك جاهزة. أنت تختار أين وتضغط نشر بنفسك.';

  @override
  String get shareAndroidFirst => 'المشاركة قريبًا على iPhone وiPad.';

  @override
  String songSaved(String name) {
    return 'حُفظ «$name» كصوت منبّه';
  }

  @override
  String get shareToQuando => 'شارك أغنية مع Quando?';

  @override
  String get shareToQuandoHint =>
      'في YouTube أو YouTube Music أو Spotify أو SoundCloud أو Apple Music اضغط مشاركة ثم Quando?. تصبح صوت منبّه يُشغَّل في تطبيقه.';

  @override
  String get askOption => 'قلها أو اكتبها';

  @override
  String get askOptionHint => '«غدًا الساعة 6»، «قبل الشروق بـ30 دقيقة»';

  @override
  String get askHint => 'مثال: أيقظني قبل الشروق بـ30 دقيقة في أيام العمل';

  @override
  String get askListening => 'أستمع…';

  @override
  String get askNotUnderstood => 'لم أجد وقتًا. جرّب «7 صباحًا في أيام العمل» أو «بعد 20 دقيقة».';

  @override
  String askAnswerFromCalendar(String name) {
    return 'من تقويمك «$name»';
  }

  @override
  String get askAnswerBuiltIn => 'أوقات Quando? لمدينتك';

  @override
  String get askNoAnswer => 'لم يُعثر على وقت بعد.';

  @override
  String get askNoSpeech => 'الصوت غير متاح على هذا الجهاز. يمكنك الكتابة.';

  @override
  String get askShabbatOff => 'فعّل السبت في الإعدادات لكي ترنّ أوقات السبت.';

  @override
  String askSaved(String what) {
    return 'تم الحفظ: $what';
  }

  @override
  String get askMic => 'تحدّث';

  @override
  String get askMorning => 'صباحًا';

  @override
  String get askEvening => 'مساءً';

  @override
  String get askUnsure => 'ربما فاتني جزء من ذلك. تحقّق قبل الحفظ.';

  @override
  String get askTeach => 'علّمني هذا';

  @override
  String askTaught(String phrase, String time) {
    return 'فهمت: “$phrase” تعني الآن $time.';
  }

  @override
  String get askSkipAction => 'تخطٍّ';

  @override
  String get askNoMatch => 'لا يوجد منبّه مطابق.';

  @override
  String askTurnedOff(String what) {
    return 'تم الإيقاف: $what';
  }

  @override
  String askSkipped(String what) {
    return 'تم التخطي: $what';
  }

  @override
  String askEventPlan(String offset, String event) {
    return '$offset “$event” في تقويمك';
  }

  @override
  String askEventNoCalendar(String event) {
    return 'اربط تقويمًا ليجد Quando? “$event”.';
  }

  @override
  String askSnoozeAll(int minutes) {
    return 'الغفوة: $minutes دقيقة، لهذا المنبّه';
  }

  @override
  String askWakeWith(String sound) {
    return 'يوقظك بـ $sound';
  }

  @override
  String get askReadAs => 'قُرئ هكذا';

  @override
  String get askHelpTitle => 'ساعد في تحسين المنبّهات الصوتية';

  @override
  String get askHelpBody => 'يرسل بشكل مجهول ما تقوله أو تكتبه وما فعلته به. بلا حساب ولا معرّف جهاز.';

  @override
  String get askHelpPromptTitle => 'هل تساعد Quando? على فهمك؟';

  @override
  String askHelpPromptBody(String sentence) {
    return 'سنرسل ما تقوله أو تكتبه، مثل «$sentence»، وهل حفظته. بشكل مجهول: بلا اسم أو حساب أو معرّف جهاز. يمكنك الإيقاف في أي وقت.';
  }

  @override
  String get askHelpYes => 'نعم، ساعد';

  @override
  String get askHelpNo => 'لا، شكرًا';

  @override
  String get askQuoteTranslation => 'الحياة ليست ما عاشه المرء، بل ما يتذكّره وكيف يتذكّره ليرويه.';

  @override
  String get askHelpQuote => '';

  @override
  String get quickSetups => 'إعدادات سريعة';

  @override
  String get qsMorningTitle => 'صباح يعمل';

  @override
  String get qsStartTitle => 'لا تفوّت أي بداية';

  @override
  String get qsStretchTitle => 'اعمل على فترات';

  @override
  String get qsWillChange => 'ما الذي سيتغير';

  @override
  String get qsAlreadyOn => 'مفعّل بالفعل. لا شيء لتغييره.';

  @override
  String get qsApply => 'تطبيق';

  @override
  String get qsDone => 'تم';

  @override
  String get qsUndo => 'تراجع';

  @override
  String get qsSnoozeTimes => 'عدد الغفوات المسموح';

  @override
  String get qsSnoozeMinutes => 'دقائق الغفوة';

  @override
  String get qsFiveLeft => 'بقيت ٥ دقائق';

  @override
  String get syncHeading => 'عندما يتغيّر التقويم';

  @override
  String get syncLive => 'اتّباع التقويم';

  @override
  String get syncLiveHint =>
      'الأحداث الجديدة تحصل على منبّه. إذا تغيّر موعد حدث يتغيّر منبّهه معه. إذا حُذف حدث يُحذف منبّهه.';

  @override
  String get syncKeepFirst => 'الإبقاء على ما رأيته أولًا';

  @override
  String get syncKeepFirstHint =>
      'الأحداث الجديدة تحصل على منبّه أيضًا. بعد ضبطه يبقى المنبّه في مكانه، حتى لو تغيّر موعد الحدث أو حُذف.';

  @override
  String get syncSnapshot => 'الأحداث الموجودة الآن فقط';

  @override
  String get syncSnapshotHint =>
      'فقط الأحداث الموجودة في تقويمك عند الحفظ، كما هي الآن. لا يُضاف شيء جديد لاحقًا.';

  @override
  String get syncHelpButton => 'كيف يعمل هذا';

  @override
  String get syncHelpTitle => 'كيف تتّبع المنبّهات تقويمك';

  @override
  String get syncHelpIntro =>
      'تستمر هذه القاعدة في البحث عن الأحداث التي تطابق بحثك. أنت تختار ما يحدث عندما يتغيّر تقويمك.';

  @override
  String get syncHelpExampleLive =>
      'مثال: قاعدة لكلمة “طبيب الأسنان”. ينقل الطبيب الموعد من الثلاثاء إلى الأربعاء، فينتقل منبّهك إلى الأربعاء أيضًا. وإذا أُلغي الموعد يختفي منبّهه.';

  @override
  String get syncHelpExampleKeepFirst =>
      'القاعدة نفسها: ينتقل الموعد إلى الأربعاء، لكن منبّهك يبقى يوم الثلاثاء كما رآه Quando? أولًا. وموعد جديد الشهر القادم يحصل على منبّهه.';

  @override
  String get syncHelpExampleSnapshot =>
      'القاعدة نفسها: تحصل على منبّهات للمواعيد الموجودة في تقويمك اليوم، وتبقى كما هي. موعد يُضاف الشهر القادم لا يحصل على منبّه.';

  @override
  String get syncHelpTip => 'غير متأكد؟ اترك “اتّباع التقويم”.';

  @override
  String get syncHelpWhenTitle => 'متى يلاحظ Quando? التغييرات؟';

  @override
  String get syncHelpWhenOpen =>
      'عندما يكون Quando? مفتوحًا: خلال ثوانٍ. تقويم Google المتصل هنا يُفحص كل دقيقتين.';

  @override
  String get syncHelpWhenClosed =>
      'عندما يكون Quando? مغلقًا: في المرة القادمة التي تفتحه فيها. حتى ذلك الحين ترنّ المنبّهات المضبوطة في أوقاتها السابقة.';

  @override
  String get syncHelpWhenClosedApple =>
      'لا يسمح iPhone وiPad للتطبيقات بمراقبة التقويم في الخلفية، لذلك تُلتقط التغييرات عند فتح Quando?.';

  @override
  String get tapMiddleToStop => 'المس الوسط للإيقاف';

  @override
  String get uiSimple => 'بسيط';

  @override
  String get uiEverything => 'كل شيء';

  @override
  String get themeTitle => 'المظهر';

  @override
  String get themeAuto => 'تلقائي';

  @override
  String get themeDark => 'داكن';

  @override
  String get themeLight => 'فاتح';

  @override
  String get firstRunTitle => 'ما مقدار ما تريد رؤيته؟';

  @override
  String get firstRunSimpleHint => 'المنبهات والأساسيات';

  @override
  String get firstRunEverythingHint => 'التقويم والسبت والمؤقتات والطقس والمزيد';

  @override
  String get firstRunEverythingHintPlain => 'التقويم والمؤقتات والطقس والمزيد';

  @override
  String get firstRunLoseTrack => 'أفقد الإحساس بالوقت';

  @override
  String missedAsk(String time) {
    return 'هل رنّ منبه $time؟';
  }

  @override
  String get missedYes => 'نعم';

  @override
  String get missedNo => 'لا';

  @override
  String get againUntilDone => 'مرة أخرى حتى الإنجاز';

  @override
  String get firstRunChangeLater => 'يمكنك تغيير هذا في أي وقت من الإعدادات.';

  @override
  String get continueLabel => 'متابعة';

  @override
  String get everyAlarm => 'كل منبه';

  @override
  String get wakeMeWith => 'أيقظني بـ';

  @override
  String get ringOrMusic => 'نغمة أو موسيقى';

  @override
  String get ringsForRow => 'يرنّ لمدة';

  @override
  String gentleBeforeValue(int minutes) {
    return 'قبل $minutes د';
  }

  @override
  String get quandoSounds => 'أصوات Quando?';

  @override
  String get aSongApps => 'أغنية (Spotify وYouTube…)';

  @override
  String get myRecording => 'تسجيلي';

  @override
  String get useForNewAlarms => 'استخدمه للمنبهات الجديدة';

  @override
  String get iWillLabel => 'عندما يرنّ هذا، سأقوم بـ…';

  @override
  String get foldVolume => 'مستوى الصوت والتلاشي';

  @override
  String get foldSnoozeStop => 'الغفوة والإيقاف';

  @override
  String get foldExtras => 'التقويم وإضافات';

  @override
  String get groupAlarms => 'المنبهات';

  @override
  String get groupCalendarShabbat => 'التقويم والسبت';

  @override
  String get groupLookQuotes => 'المظهر والاقتباسات';

  @override
  String get groupConnectionsSync => 'الاتصالات والمزامنة';

  @override
  String qsSummary(int count, int on) {
    return '$count إعدادات · $on مفعّل';
  }

  @override
  String get deleteAccount => 'Delete account';

  @override
  String get deleteAccountTitle => 'Delete account?';

  @override
  String get deleteAccountBody =>
      'Your synced alarms, settings and keys are erased from the cloud and your sign-in is removed. Alarms on this device stay.';

  @override
  String get accountDeleted => 'Account deleted';

  @override
  String get deleteAccountFailed => 'Couldn\'t delete the account. Try again.';

  @override
  String get weatherRemindersTitle => 'تذكيرات الطقس';

  @override
  String get weatherRemindersSubtitle => 'يرنّ قبل المطر أو العاصفة أو الثلج';

  @override
  String get weatherIntro =>
      'احصل على تذكيرات قبل المطر أو العاصفة الرعدية أو الثلج، بالعدد الذي تريده. يقرأ Quando? التوقعات ويضبطها على هاتفك.';

  @override
  String get weatherBackgroundNote => 'ويفحص التوقعات أيضًا في الخلفية كل ساعتين تقريبًا.';

  @override
  String get weatherOpenNote => 'يقرأ التوقعات عند فتح التطبيق ولا يستطيع الفحص وهو مغلق.';

  @override
  String get weatherNoPlace => 'اختر مكانك في الشاشة الرئيسية أولًا حتى تكون هناك توقعات للقراءة.';

  @override
  String get weatherWhichHeading => 'أي طقس';

  @override
  String get weatherWhenHeading => 'متى';

  @override
  String get weatherAnytime => 'في أي وقت من اليوم';

  @override
  String get weatherAnytimeHint => 'قبل أن يصل الطقس، مهما كنت تفعل.';

  @override
  String get weatherTied => 'قبل منبّهاتي وأحداث التقويم';

  @override
  String get weatherTiedHint =>
      'عندما تُظهر التوقعات هذا الطقس حول منبّه أو حدث، ذكّرني قبله، مثلًا قبل الخروج إلى العمل.';

  @override
  String get weatherRemindersHeading => 'التذكيرات';

  @override
  String weatherLeadMinutes(int n) {
    return 'قبل $n د';
  }

  @override
  String weatherLeadHours(int n) {
    return 'قبل $n س';
  }

  @override
  String get weatherAlarmOption => 'منبّه';

  @override
  String get weatherSoftOption => 'هادئ';

  @override
  String get weatherRemove => 'إزالة';

  @override
  String get weatherAddReminder => 'إضافة تذكير';

  @override
  String get weatherQuietHeading => 'ساعات الهدوء';

  @override
  String get weatherQuietSwitch => 'ساعات الهدوء';

  @override
  String get weatherQuietHint =>
      'لا يرنّ أي تذكير في هذا الوقت. وما يقع داخله ينتظر حتى ينتهي، إن لم يكن الطقس قد وصل بعد.';

  @override
  String get weatherQuietFrom => 'من';

  @override
  String get weatherQuietTo => 'إلى';

  @override
  String get weatherComingUp => 'قريبًا';

  @override
  String get weatherNothingComing => 'لا شيء في التوقعات لليومين القادمين.';

  @override
  String weatherRingsAt(String when) {
    return 'يرنّ $when';
  }

  @override
  String get weatherShabbatNote => 'تبقى تذكيرات الطقس صامتة في السبت والأعياد.';

  @override
  String get weatherTitleRain => 'توقّع مطر';

  @override
  String get weatherTitleThunder => 'توقّع عاصفة رعدية';

  @override
  String get weatherTitleSnow => 'توقّع ثلج';

  @override
  String get weatherTitleFog => 'توقّع ضباب';

  @override
  String weatherBodyAny(String time) {
    return 'حوالي $time';
  }

  @override
  String weatherBodyTied(String event, String time) {
    return '$event · حوالي $time';
  }

  @override
  String get alarmPriority => 'الأولوية';

  @override
  String get alarmPriorityQuiet => 'هادئ';

  @override
  String get alarmPriorityQuietHint => 'إشعار صامت';

  @override
  String get alarmPriorityNormal => 'عادي';

  @override
  String get alarmPriorityNormalHint => 'إشعار بصوت';

  @override
  String get alarmPriorityLoud => 'عالٍ';

  @override
  String get alarmPriorityLoudHint => 'منبّه بملء الشاشة، حتى في وضع عدم الإزعاج';

  @override
  String get alarmPriorityEverywhere => 'في كل مكان';

  @override
  String get alarmPriorityEverywhereHint => 'على الهاتف والبلوتوث معًا';

  @override
  String get alarmPriorityCritical => 'حرج';

  @override
  String get alarmPriorityCriticalHint => 'يرنّ حتى توقفه';

  @override
  String get testShabbatReminders => 'جرّب تذكيرات السبت';

  @override
  String get testShabbatSet => 'تم ضبط تذكيرات تجريبية. أولها يرنّ بعد دقيقة؛ يمكنك قفل الهاتف.';

  @override
  String get testShabbatNone => 'لا توجد تذكيرات للسبت مخططة بعد.';
}
