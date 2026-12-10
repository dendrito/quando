// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Vietnamese (`vi`).
class AppLocalizationsVi extends AppLocalizations {
  AppLocalizationsVi([String locale = 'vi']) : super(locale);

  @override
  String get restoreShabbatAlarms => 'Khôi phục báo thức Shabbat';

  @override
  String get chanukahLights => 'Thắp nến Hanukkah';

  @override
  String get purim => 'Purim';

  @override
  String get fastBegins => 'Bắt đầu nhịn ăn';

  @override
  String get fastEnds => 'Kết thúc nhịn ăn';

  @override
  String get fastDays => 'Ngày nhịn ăn';

  @override
  String get fastGedaliah => 'Nhịn ăn Gedaliah';

  @override
  String get fastTevet => '10 Tevet';

  @override
  String get fastEsther => 'Nhịn ăn Esther';

  @override
  String get fastTammuz => '17 Tammuz';

  @override
  String get tishaBav => 'Tisha B\'Av';

  @override
  String get festivalAlarms => 'Ngày lễ';

  @override
  String get undo => 'Hoàn tác';

  @override
  String duplicatedNamed(String name) {
    return 'Đã nhân bản “$name”';
  }

  @override
  String deletedNamed(String name) {
    return 'Đã xóa “$name”';
  }

  @override
  String get when => 'Khi nào?';

  @override
  String get newAtTime => 'Vào một giờ cụ thể';

  @override
  String get newAtTimeHint => 'Mỗi ngày làm việc lúc 7:00, một lần lúc 15:30…';

  @override
  String get newAroundEvent => 'Quanh một sự kiện';

  @override
  String get newAroundEventHint =>
      'Tìm trong lịch, giờ Shabbat và giờ mặt trời, rồi reo trước, đúng lúc hoặc sau đó';

  @override
  String get editThisAlarm => 'Sửa báo thức này';

  @override
  String editNamed(String name) {
    return 'Sửa “$name”';
  }

  @override
  String get preset => 'mẫu';

  @override
  String get editThisCalendarRule => 'Sửa quy tắc lịch này';

  @override
  String get ringThisOneAfterAll => 'Vẫn reo lần này';

  @override
  String get skipJustThisOne => 'Chỉ bỏ qua lần này';

  @override
  String get renameGroup => 'Đổi tên nhóm';

  @override
  String quickSet(String label, String time) {
    return '$label · reo lúc $time';
  }

  @override
  String get newAlarm => 'Báo thức mới';

  @override
  String get appName => 'Quando?';

  @override
  String get lockMode => 'Chế độ khóa';

  @override
  String get calendars => 'Lịch';

  @override
  String get settings => 'Cài đặt';

  @override
  String get nextAlarmHeading => 'BÁO THỨC TIẾP THEO';

  @override
  String get nothingSet => 'Chưa đặt gì';

  @override
  String get tagline => 'Mọi việc đều có lúc.';

  @override
  String sunriseAt(String time) {
    return 'Mặt trời mọc $time';
  }

  @override
  String sunsetAt(String time) {
    return 'Mặt trời lặn $time';
  }

  @override
  String get alarmsMayNotRing => 'Báo thức của bạn có thể không reo';

  @override
  String get tapToFixIt => 'Chạm để sửa';

  @override
  String inMinutes(int minutes) {
    return 'Sau $minutes phút';
  }

  @override
  String get atSunset => 'Lúc mặt trời lặn';

  @override
  String get sunset => 'Mặt trời lặn';

  @override
  String get shabbatModeIsOn => 'CHẾ ĐỘ SHABBAT ĐANG BẬT';

  @override
  String nextInCity(String city) {
    return 'TIẾP THEO · $city';
  }

  @override
  String get candleLighting => 'Thắp nến';

  @override
  String get havdalah => 'Havdalah';

  @override
  String get shabbatAndFestivals => 'Shabbat và ngày lễ';

  @override
  String get yourAlarmsHeading => 'BÁO THỨC CỦA BẠN';

  @override
  String get tapWhenToAdd => 'Chạm Khi nào? để thêm báo thức.';

  @override
  String get aroundEventsHeading => 'QUANH SỰ KIỆN';

  @override
  String searchFor(String words) {
    return 'tìm: $words';
  }

  @override
  String get thisWeekHeading => 'BÁO THỨC TUẦN NÀY';

  @override
  String get noAlarmsThisWeek => 'Không có báo thức trong 7 ngày tới.';

  @override
  String get alarmsSetThemselves => 'Báo thức tự đặt trên điện thoại này mỗi khi bạn thay đổi gì đó.';

  @override
  String cityTime(String city) {
    return 'giờ $city';
  }

  @override
  String get more => 'Thêm';

  @override
  String get turnOff => 'Tắt';

  @override
  String get turnOn => 'Bật';

  @override
  String get duplicate => 'Nhân bản';

  @override
  String get delete => 'Xóa';

  @override
  String get inOneHour => 'Sau 1 giờ';

  @override
  String get logoLabel => 'Logo Quando?';

  @override
  String get noTimesSet => 'Chưa đặt giờ';

  @override
  String get atTheMoment => 'đúng lúc đó';

  @override
  String timesRange(int count, String from, String to) {
    return '$count lần · $from đến $to';
  }

  @override
  String spanDays(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: '$n ngày');
    return '$_temp0';
  }

  @override
  String spanHours(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: '$n giờ');
    return '$_temp0';
  }

  @override
  String spanMinutes(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: '$n phút');
    return '$_temp0';
  }

  @override
  String spanSeconds(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: '$n giây');
    return '$_temp0';
  }

  @override
  String get now => 'bây giờ';

  @override
  String spanBefore(String span) {
    return '$span trước';
  }

  @override
  String spanAfter(String span) {
    return '$span sau';
  }

  @override
  String alarmCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: '$n báo thức');
    return '$_temp0';
  }

  @override
  String get allOn => 'tất cả đang bật';

  @override
  String get allOff => 'tất cả đang tắt';

  @override
  String someOn(int n) {
    return '$n đang bật';
  }

  @override
  String skippedBody(String body) {
    return 'Đã bỏ qua · $body';
  }

  @override
  String timeToTime(String from, String to) {
    return '$from – $to';
  }

  @override
  String skippedCount(int n) {
    return '$n đã bỏ qua';
  }

  @override
  String get sunNoRiseSet => 'Hôm nay mặt trời không mọc hay lặn ở đây';

  @override
  String sunProgress(int percent) {
    return 'Mặt trời đã đi qua $percent% ngày';
  }

  @override
  String get sunIsDown => 'Mặt trời đã lặn';

  @override
  String get searchCity => 'Tìm thành phố';

  @override
  String get tomorrowLower => 'ngày mai';

  @override
  String get yesterdayLower => 'hôm qua';

  @override
  String get worldClocksHeading => 'ĐỒNG HỒ THẾ GIỚI';

  @override
  String get add => 'Thêm';

  @override
  String cityHere(String city) {
    return '$city · tại đây';
  }

  @override
  String get worldClocksHint => 'Thêm thành phố để xem giờ ở đây. Vuốt sang trái để xóa.';

  @override
  String get groupNameHint => 'Công việc, Con cái, Phòng tập…';

  @override
  String get cancel => 'Hủy';

  @override
  String get ok => 'OK';

  @override
  String get noGroup => 'Không nhóm';

  @override
  String get newGroupEllipsis => 'Nhóm mới…';

  @override
  String get newGroup => 'Nhóm mới';

  @override
  String secondsShort(int n) {
    return '$n giây';
  }

  @override
  String minutesShort(int n) {
    return '$n phút';
  }

  @override
  String get minutes => 'Phút';

  @override
  String get ringFor => 'Reo trong';

  @override
  String get seconds => 'Giây';

  @override
  String get oneSecondLess => 'Bớt 1 giây';

  @override
  String get oneSecondMore => 'Thêm 1 giây';

  @override
  String inDays(int d) {
    return 'sau $d ngày';
  }

  @override
  String inDaysHours(int d, int h) {
    return 'sau $d ngày $h giờ';
  }

  @override
  String inHours(int h) {
    return 'sau $h giờ';
  }

  @override
  String inHoursMinutes(int h, int m) {
    return 'sau $h giờ $m phút';
  }

  @override
  String inMins(int m) {
    return 'sau $m phút';
  }

  @override
  String placeChange(String city, String where) {
    return '$city · $where · đổi';
  }

  @override
  String get israel => 'Israel';

  @override
  String get outsideIsrael => 'ngoài Israel';

  @override
  String get comingUpHeading => 'SẮP TỚI';

  @override
  String get lockForShabbat => 'Khóa điện thoại cho Shabbat';

  @override
  String get lockForShabbatHint => 'Từ lúc thắp nến đến Havdalah, cả ngày lễ';

  @override
  String get ownShabbatAlarmsHeading => 'BÁO THỨC SHABBAT CỦA BẠN';

  @override
  String get addShabbatAlarm => 'Thêm báo thức Shabbat hoặc ngày lễ';

  @override
  String get readyMadeHeading => 'BÁO THỨC CÓ SẴN';

  @override
  String bringBackDeleted(int n) {
    return 'Khôi phục mục đã xóa ($n)';
  }

  @override
  String get presetsHint => 'Chạm vào một mục để đổi giờ. Vuốt để xóa.';

  @override
  String get lockSentence =>
      'Thu gọn điện thoại chỉ còn đồng hồ và báo thức, cho Shabbat hoặc một đêm tập trung.';

  @override
  String get lockExplain =>
      'Khi khóa, Quando? chỉ hiện giờ, báo thức tiếp theo và lúc khóa kết thúc. Báo thức vẫn hoạt động và không thể thay đổi gì cho đến khi mở khóa.';

  @override
  String get lockNowHeading => 'KHÓA NGAY';

  @override
  String get lockAutoHeading => 'TỰ ĐỘNG KHÓA';

  @override
  String get shabbatAndFestivalsLong => 'Shabbat và ngày lễ';

  @override
  String get fromCandleToHavdalah => 'Từ lúc thắp nến đến Havdalah';

  @override
  String get lockCalendarWord => 'Trong các sự kiện lịch có từ này';

  @override
  String get lockCalendarWordHint => 'vd. khóa, thi, tập trung';

  @override
  String get leaveEmptyForNone => 'Để trống nếu không dùng';

  @override
  String get connectCalendarsFirst => 'Hãy kết nối lịch trước (biểu tượng lịch)';

  @override
  String get openWhenLockStarts => 'Mở Quando? khi bắt đầu khóa';

  @override
  String get openWhenLockStartsHint => 'Một âm thanh nhỏ 1 giây đưa Quando? lên trước để khóa';

  @override
  String get pinToScreen => 'Ghim Quando? vào màn hình';

  @override
  String get pinToScreenHint =>
      'Các ứng dụng khác không mở được khi đang khóa. Android sẽ hỏi xác nhận lần đầu.';

  @override
  String get noLocksComingUp => 'Không có lần khóa nào sắp tới.';

  @override
  String get leaveLockEarly => 'Để thoát sớm, giữ “Giữ để mở khóa” trong 3 giây.';

  @override
  String get locked => 'Đã khóa';

  @override
  String get shabbatShalom => 'Shabbat shalom';

  @override
  String get chagSameach => 'Chag sameach';

  @override
  String get unlocksHeading => 'MỞ KHÓA';

  @override
  String get nowCap => 'Bây giờ';

  @override
  String get nextAlarm => 'Báo thức tiếp theo';

  @override
  String get holdToUnlock => 'Giữ để mở khóa';

  @override
  String get lockSentenceCalm =>
      'Khóa điện thoại chỉ còn đồng hồ và báo thức: cho kỳ thi, cuộc họp hay buổi tối yên tĩnh.';

  @override
  String get lockCalendarHeading => 'THEO LỊCH';

  @override
  String get lockCalendarExplain =>
      'Khóa trong một sự kiện, hoặc từ một sự kiện đến sự kiện tiếp theo bạn chọn. Dùng được với mọi lịch đã chọn, cả lịch chia sẻ.';

  @override
  String get lockAddCalendar => 'Thêm khóa theo lịch';

  @override
  String get lockEditCalendar => 'Khóa theo lịch';

  @override
  String get lockDuring => 'Trong sự kiện';

  @override
  String get lockBetween => 'Giữa hai sự kiện';

  @override
  String get lockStartsAt => 'Sự kiện có tên…';

  @override
  String get lockStartsAtBetween => 'Bắt đầu ở sự kiện tên…';

  @override
  String get lockEndsAt => 'Kết thúc ở sự kiện tiếp theo tên…';

  @override
  String get lockStartHint => 'vd. thi, tập trung, gym';

  @override
  String get lockEndHint => 'vd. về nhà';

  @override
  String get lockAnyCalendar => 'Lịch bất kỳ';

  @override
  String get lockNoMatches => 'Chưa có gì trong lịch khớp.';

  @override
  String get lockNextTimes => 'LẦN TỚI';

  @override
  String lockDuringTitle(String a) {
    return 'Trong “$a”';
  }

  @override
  String lockBetweenTitle(String a, String b) {
    return 'Từ “$a” đến “$b” tiếp theo';
  }

  @override
  String lockShabbatCalendarFound(String name) {
    return '“$name” có giờ Shabbat.';
  }

  @override
  String get lockShabbatFromCalendar => 'Khóa từ lúc thắp nến đến Havdalah';

  @override
  String get lockShabbatFromCalendarHint => 'Dùng giờ trong lịch đó, có nến trên màn hình khóa.';

  @override
  String get lockMoreWays => 'Cách khóa khác';

  @override
  String get lockQuietTime => 'Giờ yên tĩnh';

  @override
  String nextCandleLightingFrom(String time, String name) {
    return 'Lần thắp nến tới: $time, từ $name';
  }

  @override
  String get calendarAlarm => 'Báo thức lịch';

  @override
  String get connectCalendars => 'Kết nối lịch';

  @override
  String get calendarAlarmsHeading => 'BÁO THỨC LỊCH';

  @override
  String get calendarNoneYet => 'Chưa có. Bắt đầu với cái này, rồi thay đổi tùy ý:';

  @override
  String get fifteenBeforeEvery => '15 phút trước mỗi sự kiện';

  @override
  String get useTheseCalendarsHeading => 'DÙNG CÁC LỊCH NÀY';

  @override
  String get noTimedEvents => 'Không có sự kiện có giờ sắp tới trong các lịch này.';

  @override
  String get atTheStart => 'lúc bắt đầu';

  @override
  String everyForBefore(String every, String span) {
    return 'mỗi $every trong $span trước';
  }

  @override
  String spanAfterItEnds(String span) {
    return '$span sau khi kết thúc';
  }

  @override
  String get noAlarmsChosen => 'Chưa chọn báo thức';

  @override
  String get gentleWakeUp => 'Thức dậy nhẹ nhàng';

  @override
  String gentleSummary(int minutes, String sound) {
    return '$minutes phút trước · $sound';
  }

  @override
  String get off => 'Tắt';

  @override
  String get gentleSentence =>
      'Một âm thanh êm dịu bắt đầu khẽ trước báo thức, để bạn không bao giờ giật mình tỉnh dậy.';

  @override
  String get gentleExplain => 'Nó to dần, đưa bạn ra khỏi giấc ngủ nông và dừng ngay trước khi báo thức reo.';

  @override
  String get startsBeforeHeading => 'BẮT ĐẦU TRƯỚC BÁO THỨC';

  @override
  String get leadUpSoundHeading => 'ÂM THANH DẪN';

  @override
  String get listen => 'Nghe thử';

  @override
  String get whoRecordedThese => 'Ai đã thu những âm thanh này';

  @override
  String get done => 'Xong';

  @override
  String get soundCredits => 'Nguồn âm thanh';

  @override
  String yourTimeCity(String city) {
    return 'Giờ của bạn ($city)';
  }

  @override
  String get anotherCity => 'Thành phố khác…';

  @override
  String get ringingIn5 => 'Reo sau 5 giây…';

  @override
  String get alarmSaved => 'Đã lưu báo thức.';

  @override
  String alarmSetFor(String span) {
    return 'Báo thức sẽ reo sau $span.';
  }

  @override
  String hoursMinutesShort(int h, int m) {
    return '$h giờ $m phút';
  }

  @override
  String get editAlarm => 'Sửa báo thức';

  @override
  String get previewCaps => 'NGHE THỬ';

  @override
  String get saveCaps => 'LƯU';

  @override
  String cityTimeForYou(String city, String time) {
    return 'giờ $city · $time giờ của bạn';
  }

  @override
  String repeatHeading(String repeat) {
    return 'LẶP LẠI · $repeat';
  }

  @override
  String get labelField => 'Nhãn (được đọc to nếu bật báo thức bằng giọng nói)';

  @override
  String get group => 'Nhóm';

  @override
  String ringsForHeading(String span) {
    return 'REO TRONG $span';
  }

  @override
  String useDefault(String value) {
    return 'Dùng mặc định ($value)';
  }

  @override
  String get save => 'Lưu';

  @override
  String get sameTime => 'cùng giờ';

  @override
  String get untilYouStopIt => 'Đến khi bạn tắt';

  @override
  String get alarm => 'Báo thức';

  @override
  String get once => 'Một lần';

  @override
  String get everyDay => 'Mỗi ngày';

  @override
  String get weekdays => 'Ngày làm việc';

  @override
  String get weekends => 'Cuối tuần';

  @override
  String timeInCity(String time, String city) {
    return '$time giờ $city';
  }

  @override
  String eventsMatching(String words) {
    return 'Sự kiện có “$words”';
  }

  @override
  String get everyEvent => 'Mọi sự kiện';

  @override
  String get sunrise => 'Mặt trời mọc';

  @override
  String havdalahEndOf(String day) {
    return 'Havdalah · kết thúc $day';
  }

  @override
  String get yomTov => 'Yom tov';

  @override
  String get shabbat => 'Shabbat';

  @override
  String get presetCountdown => 'Đếm ngược đến giờ thắp nến';

  @override
  String get presetHourly => 'Mỗi giờ, từ 6 giờ trước';

  @override
  String get presetDailyWeek => 'Mỗi ngày một lần, trong tuần trước';

  @override
  String get presetSecondNight => 'Nến đêm thứ hai';

  @override
  String get presetFridayReminder => 'Nhắc trước 3 giờ: sạc điện thoại';

  @override
  String get presetFridayReminderLabel => 'Sạc điện thoại và đặt báo thức cho ngày mai';

  @override
  String get presetSunset => 'Mặt trời lặn, và 15 phút trước đó';

  @override
  String get pesach => 'Lễ Vượt Qua';

  @override
  String get shavuot => 'Shavuot';

  @override
  String get roshHashanah => 'Rosh Hashanah';

  @override
  String get yomKippur => 'Yom Kippur';

  @override
  String get sukkot => 'Sukkot';

  @override
  String get sheminiAtzeret => 'Shemini Atzeret';

  @override
  String get simchatTorah => 'Simchat Torah';

  @override
  String get readyNotifications => 'Hiện báo thức';

  @override
  String get readyNotificationsWhy => 'Cho phép màn hình báo thức và nút Tắt hiện lên.';

  @override
  String get readyFullScreen => 'Reo trên màn hình khóa';

  @override
  String get readyFullScreenWhy => 'Hiện báo thức toàn màn hình, kể cả khi điện thoại đang khóa.';

  @override
  String get readyExact => 'Reo đúng phút';

  @override
  String get readyExactWhy => 'Nếu không, điện thoại có thể trễ báo thức vài phút.';

  @override
  String get readyBattery => 'Tiếp tục chạy khi tiết kiệm pin';

  @override
  String get readyBatteryWhy => 'Ngăn chế độ tiết kiệm pin tắt tiếng báo thức vào ban đêm.';

  @override
  String get tipXiaomi =>
      'Điện thoại Xiaomi: trong Cài đặt › Ứng dụng › Quando?, bật Tự khởi động và đặt Tiết kiệm pin thành Không hạn chế.';

  @override
  String get tipSamsung =>
      'Điện thoại Samsung: trong Cài đặt › Pin › Giới hạn sử dụng nền, đảm bảo Quando? không bị đưa vào ngủ.';

  @override
  String get tipHuawei =>
      'Điện thoại Huawei và Honor: trong Cài đặt › Pin › Khởi chạy ứng dụng, đặt Quando? thành Quản lý thủ công và cho phép tất cả.';

  @override
  String get tipOther =>
      'Trên điện thoại này: trong Cài đặt › Pin, cho phép Quando? chạy nền và tắt tối ưu hóa.';

  @override
  String get testRing => 'Reo thử';

  @override
  String get testRingBody => 'Quando? có thể đánh thức bạn';

  @override
  String get ringsIn20 => 'Reo sau 20 giây. Hãy khóa điện thoại ngay và chờ.';

  @override
  String get readyToRing => 'Sẵn sàng reo';

  @override
  String get checkingPhone => 'Đang kiểm tra điện thoại…';

  @override
  String get phoneReady => 'Điện thoại của bạn sẵn sàng reo mọi báo thức đúng giờ.';

  @override
  String thingsNeedFixing(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Cần sửa $n mục, nếu không báo thức có thể không reo.',
    );
    return '$_temp0';
  }

  @override
  String get fix => 'Sửa';

  @override
  String get testIn20 => 'Thử: reo sau 20 giây';

  @override
  String get testIn20Hint =>
      'Khóa điện thoại và đặt xuống. Nếu báo thức reo toàn màn hình, mọi thứ đã sẵn sàng.';

  @override
  String get readyToRingHint => 'Kiểm tra điện thoại reo mọi báo thức đúng giờ';

  @override
  String get connections => 'Kết nối';

  @override
  String get timeZoneHeading => 'MÚI GIỜ';

  @override
  String get followPhone => 'Theo điện thoại';

  @override
  String followPhoneNow(String city) {
    return 'Hiện là $city. Tự đổi khi bạn đi xa.';
  }

  @override
  String get zoneFixed => 'Cố định. Báo thức giữ giờ này kể cả khi bạn đi xa.';

  @override
  String get shabbatCityHeading => 'THÀNH PHỐ CHO SHABBAT';

  @override
  String get inIsraelOneDay => 'Ở Israel (một ngày lễ)';

  @override
  String candleMinutesHeading(int n) {
    return 'NẾN: $n PHÚT TRƯỚC KHI MẶT TRỜI LẶN';
  }

  @override
  String get endOfShabbatHeading => 'KẾT THÚC SHABBAT VÀ NGÀY LỄ';

  @override
  String get nightfallGeonim => 'Lúc sao mọc (Geonim, 8,5°)';

  @override
  String get sephardiLondon => 'S&P London';

  @override
  String get rabbeinuTam => '72 phút sau khi mặt trời lặn (Rabbeinu Tam)';

  @override
  String get whenAlarmRingsHeading => 'KHI BÁO THỨC REO';

  @override
  String get recordOrAddSounds => 'Thu hoặc thêm âm thanh';

  @override
  String get ringsForThisLong => 'Reo trong khoảng này, rồi tự dừng';

  @override
  String get sameFades => 'Hiệu ứng to/nhỏ dần giống nhau cho mọi báo thức';

  @override
  String get sameFadesOn => 'Thay hiệu ứng của từng báo thức. Mỗi báo thức giữ âm lượng riêng.';

  @override
  String get sameFadesOff => 'Tắt: mỗi báo thức dùng hiệu ứng đặt trong Âm lượng của nó.';

  @override
  String get sayItOutLoud => 'Đọc to';

  @override
  String get sayItOutLoudHint => 'Đọc báo thức dùng để làm gì, vd. “Thắp nến, 15 phút trước”';

  @override
  String get noSnooze => 'Không báo lại';

  @override
  String snoozeUpTo(int times, int minutes) {
    return 'Báo lại tối đa $times× mỗi lần $minutes phút';
  }

  @override
  String get wakeUpCheck => 'Kiểm tra đã dậy';

  @override
  String get wakeUpCheckHint => 'Sau khi tắt, sẽ reo lại sau 3 phút nếu bạn không chạm “Tôi dậy rồi”';

  @override
  String get solveSum => 'Giải phép tính để tắt';

  @override
  String get provesAwake => 'Chứng minh bạn đã tỉnh';

  @override
  String get shabbatNoTasks =>
      'Vào Shabbat và ngày lễ, những điều này không áp dụng: báo thức tự dừng và không bao giờ yêu cầu chạm vào điện thoại.';

  @override
  String get testAlarmIn1 => 'Reo báo thức thử sau 1 phút';

  @override
  String get timesDisclaimer =>
      'Giờ được tính trên điện thoại. Với trường hợp khó, hãy hỏi rabbi của bạn hoặc xem lịch cộng đồng.';

  @override
  String get recommended => 'Khuyên dùng';

  @override
  String get chooseCity => 'Chọn thành phố';

  @override
  String get testOnlyOnPhone => 'Báo thức thử chỉ chạy trên điện thoại.';

  @override
  String get testAlarm => 'Báo thức thử';

  @override
  String get testAlarmBody => 'Báo thức của bạn sẽ reo như thế này';

  @override
  String get testAlarmIn1Set => 'Báo thức thử sau 1 phút. Bạn có thể khóa điện thoại.';

  @override
  String get presetGone => 'Mẫu này không còn nữa.';

  @override
  String get editPreset => 'Sửa mẫu';

  @override
  String get on => 'Bật';

  @override
  String get ringsHeading => 'REO';

  @override
  String get noTimesYet => 'Chưa có giờ. Thêm ở bên dưới.';

  @override
  String get atTheMomentItself => 'Đúng thời điểm đó';

  @override
  String get remove => 'Xóa';

  @override
  String get addATime => 'Thêm giờ';

  @override
  String get resetPreset => 'Khôi phục bản gốc';

  @override
  String get skipOneHint => 'Để bỏ qua một báo thức, chạm vào nó trong “Báo thức tuần này” ở màn hình chính.';

  @override
  String get unitMinutes => 'phút';

  @override
  String get unitHours => 'giờ';

  @override
  String get unitDays => 'ngày';

  @override
  String get before => 'Trước';

  @override
  String get after => 'Sau';

  @override
  String get oneWeek => '1 tuần';

  @override
  String daysShort(int n) {
    return '$n ngày';
  }

  @override
  String hoursShort(int n) {
    return '$n giờ';
  }

  @override
  String get howToSearch => 'Cách tìm';

  @override
  String get searchHelpWord => 'Tiêu đề có “dentist”, không phân biệt hoa thường';

  @override
  String get searchHelpStar => '* là chữ bất kỳ: dentist, dentures';

  @override
  String get searchHelpQuestion => '? là một chữ: yoga, toga';

  @override
  String get searchHelpPhrase => 'Đúng cụm từ này';

  @override
  String get searchHelpAnd => 'Cả hai từ (AND)';

  @override
  String get searchHelpOr => 'Một trong hai. | cũng được';

  @override
  String get searchHelpNot => 'Loại trừ. NOT và ! cũng được';

  @override
  String get searchHelpBrackets => 'Dấu ngoặc nhóm các từ';

  @override
  String get searchHelpEmpty => 'Để trống để reo ở mọi sự kiện.';

  @override
  String get customTime => 'Thời gian khác';

  @override
  String get other => 'Khác';

  @override
  String get sun => 'Mặt trời';

  @override
  String get calendar => 'Lịch';

  @override
  String get newEventAlarm => 'Báo thức sự kiện mới';

  @override
  String get eventAlarm => 'Báo thức sự kiện';

  @override
  String get findEventsHeading => 'TÌM SỰ KIỆN';

  @override
  String get searchEventsHint => 'Tìm: nha sĩ, gym OR yoga, nha*…';

  @override
  String get alsoBuiltInTimes => 'Cả giờ Shabbat, ngày lễ và mặt trời';

  @override
  String get alsoBuiltInTimesHint => 'vd. “nến*”, “havdalah”, “mặt trời lặn”';

  @override
  String get allMyCalendars => 'Tất cả lịch của tôi';

  @override
  String get connectToSearch => 'Kết nối lịch để tìm trong đó';

  @override
  String get searching => 'Đang tìm…';

  @override
  String get nothingMatches60 => 'Không có kết quả trong 60 ngày tới';

  @override
  String eventsIn60(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: '$n sự kiện trong 60 ngày tới');
    return '$_temp0';
  }

  @override
  String nextRingsAt(String times, String title) {
    return 'Tiếp theo: reo lúc $times cho “$title”';
  }

  @override
  String showMoreLeft(int n) {
    return 'Hiện thêm (còn $n)';
  }

  @override
  String get ringBeforeStartsHeading => 'REO TRƯỚC KHI BẮT ĐẦU';

  @override
  String get ringWhenStarts => 'Reo khi bắt đầu';

  @override
  String get repeatBeforeHeading => 'VÀ LẶP LẠI TRƯỚC ĐÓ';

  @override
  String get everyPrefix => 'Mỗi ';

  @override
  String get offLower => 'tắt';

  @override
  String get forInfix => '  trong ';

  @override
  String get ringAfterEndsHeading => 'REO SAU KHI KẾT THÚC';

  @override
  String get nameOptional => 'Tên (không bắt buộc)';

  @override
  String get toppedUp => 'Báo thức đã được đặt cho 7 ngày tới và được bổ sung mỗi khi bạn mở Quando?.';

  @override
  String get back => 'Quay lại';

  @override
  String get next => 'Tiếp';

  @override
  String get stepWhichEvents => 'Sự kiện nào';

  @override
  String get stepWhenToRing => 'Khi nào reo';

  @override
  String get stepHowItRings => 'Reo thế nào';

  @override
  String defaultNamed(String name) {
    return 'Mặc định ($name)';
  }

  @override
  String get phoneAlarmSound => 'Âm báo thức của điện thoại';

  @override
  String get onlineRadio => 'Radio trực tuyến';

  @override
  String songLinkOpens(String app) {
    return 'Liên kết bài hát · mở $app';
  }

  @override
  String get builtIn => 'Có sẵn';

  @override
  String get yourRecording => 'Bản thu của bạn';

  @override
  String get sound => 'Âm thanh';

  @override
  String get wakeToOwnSound => 'Thức dậy với âm thanh của riêng bạn';

  @override
  String get wakeToOwnSoundHint => 'Giọng bạn, một bài hát, Spotify hoặc radio trực tiếp';

  @override
  String musicAdded(String name) {
    return 'Đã thêm $name. Chọn làm âm thanh cho bất kỳ báo thức nào.';
  }

  @override
  String get playlists => 'Danh sách phát';

  @override
  String get likedSongs => 'Bài hát đã thích';

  @override
  String get noPlaylists => 'Chưa có danh sách phát.';

  @override
  String get noLikedSongs => 'Chưa có bài hát đã thích.';

  @override
  String get needsMic => 'Quando? cần micrô để ghi âm.';

  @override
  String recordingN(int n) {
    return 'Bản ghi $n';
  }

  @override
  String couldNotAddFile(String error) {
    return 'Không thể thêm tệp đó: $error';
  }

  @override
  String get addSongLink => 'Thêm liên kết bài hát';

  @override
  String get songLink => 'Liên kết bài hát';

  @override
  String get songLinkHowTo =>
      'Trong Spotify, Apple Music, YouTube, YouTube Music hoặc SoundCloud, chạm Chia sẻ, rồi Sao chép liên kết, và dán vào đây.';

  @override
  String get songNameHint => 'Tên, vd. Danh sách buổi sáng';

  @override
  String get whenAlarmGoesOffHeading => 'KHI BÁO THỨC REO';

  @override
  String get playTheSong => 'Phát bài hát';

  @override
  String get ringThenOpen => 'Reo, rồi mở';

  @override
  String get playTheSongHint =>
      'Ứng dụng của nó mở ra và phát. Nếu im lặng 10 giây, âm dự phòng sẽ reo để bạn luôn thức dậy. Báo thức có nhiệm vụ sẽ reo trước rồi mới mở.';

  @override
  String get ringThenOpenHint => 'Âm dự phòng reo. Tắt sẽ mở bài hát trong ứng dụng của nó.';

  @override
  String get playForHeading => 'PHÁT TRONG';

  @override
  String get pausesAfter =>
      'Quando? tạm dừng bài hát sau khoảng thời gian này bằng phím tạm dừng của điện thoại.';

  @override
  String get backupSoundHeading => 'ÂM DỰ PHÒNG';

  @override
  String get notALink => 'Đó có vẻ không phải là liên kết.';

  @override
  String songOn(String app) {
    return 'Bài hát trên $app';
  }

  @override
  String get theWeb => 'web';

  @override
  String get pickFromYouTube => 'Chọn từ YouTube của tôi';

  @override
  String get youTubeAndMusic => 'YouTube và YouTube Music';

  @override
  String get youTubeOn => 'Đã kết nối · giữ để đăng xuất';

  @override
  String get youTubeSignIn => 'Đăng nhập bằng Google';

  @override
  String get addSongLinkInstead => 'Hãy thêm liên kết bài hát thay vào đó.';

  @override
  String get googleSignInFailed => 'Đăng nhập Google chưa hoàn tất. Hãy thử lại.';

  @override
  String get myYouTube => 'YouTube của tôi';

  @override
  String get spotifyDirectOn => 'Phát trực tiếp Spotify đang bật';

  @override
  String get spotifyDirect => 'Phát trực tiếp Spotify';

  @override
  String get spotifyDirectOnHint => 'Bật · chạm để tắt';

  @override
  String get spotifyDirectHint => 'Phát đúng bài hát. Cần Premium.';

  @override
  String get spotifyComingSoon => 'Sắp có · cần Premium';

  @override
  String get spotifyFailed =>
      'Spotify không kết nối được. Kiểm tra ứng dụng Spotify đã cài, bạn đã đăng nhập và có Premium.';

  @override
  String get nameThisSound => 'Đặt tên cho âm thanh này';

  @override
  String get sounds => 'Âm thanh';

  @override
  String get soundsSentence =>
      'Thức dậy với giọng nói của bạn, một bài hát, danh sách phát hoặc radio trực tiếp.';

  @override
  String stopTimer(String time) {
    return 'Dừng · $time';
  }

  @override
  String get record => 'Ghi âm';

  @override
  String get addAFile => 'Thêm tệp';

  @override
  String get addSongLinkLong => 'Thêm liên kết bài hát (Spotify, Apple Music, YouTube…)';

  @override
  String get musicAppsHeading => 'ỨNG DỤNG NHẠC';

  @override
  String get pickFromSpotify => 'Chọn từ Spotify của tôi';

  @override
  String get yourPlaylistsAndLiked => 'Danh sách phát và bài hát bạn thích';

  @override
  String get mySpotify => 'Spotify của tôi';

  @override
  String get spotifySignInFailed => 'Không thể đăng nhập Spotify.';

  @override
  String get appleMusicNote => 'Đăng nhập sẽ có cùng phiên bản iPhone. Hiện tại, hãy thêm liên kết bài hát.';

  @override
  String noSignInNote(String service) {
    return '$service không cho ứng dụng khác đăng nhập. Hãy thêm liên kết bài hát thay vào đó.';
  }

  @override
  String get wakeToRadio => 'Thức dậy với radio trực tuyến';

  @override
  String get soundsExplain =>
      'Ghi âm tối đa 5 phút, thêm tệp, liên kết bài hát hoặc radio trực tiếp. Nếu có lỗi, âm dự phòng sẽ reo.';

  @override
  String get yourSoundsHeading => 'ÂM THANH CỦA BẠN';

  @override
  String playsIn(String app) {
    return 'Phát trong $app';
  }

  @override
  String opensIn(String app) {
    return 'Mở trong $app';
  }

  @override
  String forSpan(String span) {
    return 'trong $span';
  }

  @override
  String get defaultLabel => 'Mặc định';

  @override
  String get radioUnreachable => 'Không thể tải danh sách đài. Kiểm tra kết nối của bạn.';

  @override
  String get addStreamAddress => 'Thêm địa chỉ stream';

  @override
  String get notAStream => 'Đó có vẻ không phải địa chỉ stream (bắt đầu bằng http).';

  @override
  String get anyGenre => 'Mọi thể loại';

  @override
  String get stationName => 'Tên đài';

  @override
  String get closeSearch => 'Đóng tìm kiếm';

  @override
  String get searchByName => 'Tìm theo tên';

  @override
  String get anywhere => 'Mọi nơi';

  @override
  String get noStations => 'Không tìm thấy đài. Thử thể loại hoặc quốc gia khác.';

  @override
  String wakeUpTo(String name) {
    return 'Thức dậy với $name';
  }

  @override
  String get notQuite => 'Gần đúng. Thử lại nhé.';

  @override
  String shabbatStopsItself(int n) {
    return 'Chế độ Shabbat: tự dừng sau $n giây. Không cần chạm vào điện thoại.';
  }

  @override
  String get solveToSnooze => 'GIẢI ĐỂ BÁO LẠI';

  @override
  String get solveToStop => 'GIẢI ĐỂ TẮT';

  @override
  String get answer => 'Đáp án';

  @override
  String get snooze => 'Báo lại';

  @override
  String get stop => 'Tắt';

  @override
  String get shakeToSnooze => 'LẮC ĐỂ BÁO LẠI';

  @override
  String get shakeToStop => 'LẮC ĐỂ TẮT';

  @override
  String get shakeHard => 'Lắc mạnh điện thoại đến khi thanh đầy.';

  @override
  String get cantShake => 'Không lắc được? Giải phép tính';

  @override
  String get pairsToSnooze => 'GHÉP CẶP ĐỂ BÁO LẠI';

  @override
  String get pairsToStop => 'GHÉP CẶP ĐỂ TẮT';

  @override
  String get typeToSnooze => 'GÕ CÂU NÀY ĐỂ BÁO LẠI';

  @override
  String get typeToStop => 'GÕ CÂU NÀY ĐỂ TẮT';

  @override
  String get scanToSnooze => 'QUÉT MÃ ĐỂ BÁO LẠI';

  @override
  String get scanToStop => 'QUÉT MÃ ĐỂ TẮT';

  @override
  String ringAgainUnless(int n) {
    return 'Tôi sẽ reo lại sau $n phút nếu bạn không chạm bên dưới.';
  }

  @override
  String get imUp => 'Tôi dậy rồi';

  @override
  String snoozeMin(int n) {
    return 'Báo lại $n phút';
  }

  @override
  String snoozeMinLeft(int n, int left) {
    return 'Báo lại $n phút · còn $left';
  }

  @override
  String get noSnoozesLeft => 'Hết lượt báo lại';

  @override
  String get stopThenOpen => 'Tắt · rồi mở';

  @override
  String get startingSong => 'Đang bắt đầu bài hát';

  @override
  String wayToStop(String way) {
    return '$way để tắt';
  }

  @override
  String wayToSnooze(String way) {
    return '$way để báo lại';
  }

  @override
  String ringsForMore(int n) {
    return 'Reo thêm $n giây';
  }

  @override
  String get leftToRing => 'còn lại';

  @override
  String get wayVolumeButtons => 'Nút âm lượng';

  @override
  String get wayShake => 'Lắc điện thoại';

  @override
  String get taskNothing => 'Không gì';

  @override
  String get taskSum => 'Giải phép tính';

  @override
  String get taskShake => 'Lắc 30 lần';

  @override
  String get taskMemory => 'Trò chơi trí nhớ';

  @override
  String get taskPhrase => 'Gõ một câu';

  @override
  String get taskScan => 'Quét mã';

  @override
  String get noLimit => 'không giới hạn';

  @override
  String upToTimes(int n) {
    return 'tối đa $n×';
  }

  @override
  String shorterEachTime(int n) {
    return 'ngắn hơn $n phút mỗi lần';
  }

  @override
  String autoSnoozeAfter(int n) {
    return 'tự báo lại sau $n phút';
  }

  @override
  String get card => 'Lá bài';

  @override
  String get hiddenCard => 'Lá bài úp';

  @override
  String get phrase1 => 'Tôi đã thức và hôm nay là của tôi';

  @override
  String get phrase2 => 'Không phải bây giờ thì khi nào';

  @override
  String get phrase3 => 'Chào buổi sáng tôi và những người tôi yêu';

  @override
  String get phrase4 => 'Chân tôi chạm đất và tôi đã dậy';

  @override
  String get phrase5 => 'Hôm nay tôi bắt đầu lại';

  @override
  String get notQuiteWords => 'Gần đúng, hãy kiểm tra từng từ.';

  @override
  String get typeItHere => 'Gõ vào đây';

  @override
  String get differentCode => 'Đó là mã khác.';

  @override
  String get cameraUnavailable => 'Máy ảnh không khả dụng.';

  @override
  String get cantScan => 'Không quét được? Giải phép tính';

  @override
  String get saveCodeToScan => 'Lưu một mã để quét';

  @override
  String get saveCodeHint =>
      'Hướng vào mã vạch hoặc mã QR ở nơi bạn phải đi bộ tới, như một hộp trong bếp hoặc kem đánh răng trong phòng tắm. Để tắt báo thức, bạn sẽ quét lại nó.';

  @override
  String get cameraUnavailableSettings => 'Máy ảnh không khả dụng. Cho phép truy cập máy ảnh trong Cài đặt.';

  @override
  String gentleToGo(int n) {
    return 'Thức dậy nhẹ nhàng · còn $n phút';
  }

  @override
  String previewBody(String body) {
    return 'Nghe thử · $body';
  }

  @override
  String snoozedBody(String body) {
    return 'Đã báo lại: $body';
  }

  @override
  String get areYouUp => 'Bạn dậy chưa?';

  @override
  String get tapImUp => 'Chạm “Tôi dậy rồi” để tắt';

  @override
  String get volume => 'Âm lượng';

  @override
  String get wakeCheckOn => 'Kiểm tra đã dậy đang bật';

  @override
  String get stopsAtOnce => 'Dừng ngay';

  @override
  String get ringsAgainIfNotUp => 'Reo lại nếu bạn chưa dậy';

  @override
  String get openAppAfter => 'Mở ứng dụng sau đó';

  @override
  String get noTask => 'Không nhiệm vụ';

  @override
  String get codeSaved => 'Đã lưu mã';

  @override
  String get tapToSaveDifferent => 'Chạm để lưu mã khác';

  @override
  String get controlsHeading => 'ĐIỀU KHIỂN';

  @override
  String get onScreen => 'Trên màn hình';

  @override
  String get taskHeading => 'NHIỆM VỤ';

  @override
  String get none => 'Không';

  @override
  String get snoozeSentence => 'Thêm năm phút? Chọn bao lâu, bao nhiêu lần và cần làm gì.';

  @override
  String get settingsHeading => 'CÀI ĐẶT';

  @override
  String get snoozeTime => 'Thời gian báo lại';

  @override
  String get snoozeTimeHint => 'Lần báo lại đầu tiên dài bao lâu';

  @override
  String get shortenSnoozes => 'Rút ngắn các lần báo lại sau';

  @override
  String get shortenSnoozesHint => 'Mỗi lần báo lại sau lần đầu ngắn hơn chừng này';

  @override
  String get autoSnooze => 'Tự báo lại';

  @override
  String get autoSnoozeHint => 'Nếu bạn không chạm, nó tự báo lại sau';

  @override
  String get never => 'Không bao giờ';

  @override
  String get snoozeLimit => 'Giới hạn báo lại';

  @override
  String get snoozeLimitHint => 'Bạn có thể báo lại bao nhiêu lần';

  @override
  String get unlimited => 'Không giới hạn';

  @override
  String get useSnoozeFromSettings => 'Dùng báo lại từ Cài đặt';

  @override
  String get stopSentence => 'Cách tắt báo thức và việc phải làm trước.';

  @override
  String get shabbatNoTask => 'Vào Shabbat và ngày lễ, báo thức tự dừng và không bao giờ đòi nhiệm vụ.';

  @override
  String get volumeSentence => 'Reo to cỡ nào và lên đến đó nhẹ nhàng ra sao.';

  @override
  String get openAfterAlarm => 'Mở sau báo thức';

  @override
  String get pickAnApp => 'Chọn ứng dụng';

  @override
  String get orPasteLink => 'Hoặc dán liên kết: https://…';

  @override
  String get useThisLink => 'Dùng liên kết này';

  @override
  String get noAppsFound => 'Không tìm thấy ứng dụng.';

  @override
  String get weather => 'Thời tiết';

  @override
  String get news => 'Tin tức';

  @override
  String get usePhoneVolume => 'Dùng âm lượng báo thức của điện thoại';

  @override
  String get setsPhoneVolume => 'Đặt âm lượng báo thức của điện thoại khi reo, rồi trả lại như cũ.';

  @override
  String get fadeInOff => 'Không to dần, âm lượng tối đa ngay';

  @override
  String fadeInOver(String span) {
    return 'To dần trong $span';
  }

  @override
  String get fadeOutOff => 'Không nhỏ dần';

  @override
  String fadeOutOver(String span) {
    return 'Nhỏ dần trong $span cuối';
  }

  @override
  String get fadesExplain =>
      'Nhỏ dần xảy ra khi báo thức tự dừng. Nếu hiệu ứng dài hơn thời gian reo, cả hai sẽ được rút ngắn.';

  @override
  String get soundSoftChime => 'Chuông nhẹ';

  @override
  String get soundMorningRise => 'Bình minh';

  @override
  String get soundClassicBeep => 'Tiếng bíp cổ điển';

  @override
  String get calmCity => 'Buổi sáng phố yên bình';

  @override
  String get calmBirds => 'Chim hót lúc bình minh';

  @override
  String get calmWaves => 'Sóng vỗ bờ';

  @override
  String get calmRain => 'Mưa nhẹ';

  @override
  String get calmStream => 'Suối trong rừng';

  @override
  String get calmWind => 'Gió nhẹ';

  @override
  String get calmFire => 'Lửa tí tách';

  @override
  String get calmNight => 'Đêm hè';

  @override
  String get publicDomain => 'Phạm vi công cộng';

  @override
  String get phoneVolume => 'Âm lượng điện thoại';

  @override
  String fadesIn(String span) {
    return 'to dần trong $span';
  }

  @override
  String fadesOut(String span) {
    return 'nhỏ dần trong $span';
  }

  @override
  String get noFade => 'không hiệu ứng';

  @override
  String minSecShort(int m, int s) {
    return '$m phút $s giây';
  }

  @override
  String get happensRings => 'Reo';

  @override
  String get happensStopped => 'Bạn tắt';

  @override
  String get happensSnoozed => 'Bạn báo lại';

  @override
  String get happensAutoStopped => 'Tự dừng';

  @override
  String get eventLower => 'sự kiện';

  @override
  String get appTest => 'Thử Quando?';

  @override
  String get pushoverConnected => 'Pushover đã kết nối';

  @override
  String get webhookConnected => 'Webhook đã kết nối';

  @override
  String pushoverSaid(int code, String body) {
    return 'Pushover trả về $code: $body';
  }

  @override
  String couldNotReachPushover(String error) {
    return 'Không thể kết nối Pushover ($error)';
  }

  @override
  String itAnswered(int code) {
    return 'Trả về $code';
  }

  @override
  String couldNotReachIt(String error) {
    return 'Không thể kết nối ($error)';
  }

  @override
  String get calendarNotAllowed => 'Chưa được cấp quyền truy cập lịch.';

  @override
  String get playlist => 'Danh sách phát';

  @override
  String songCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: '$n bài hát');
    return '$_temp0';
  }

  @override
  String get spotifySaidNo =>
      'Spotify từ chối. Trong bảng điều khiển Spotify, đánh dấu Web API cho Quando? và thêm tài khoản của bạn vào User Management.';

  @override
  String serviceDidntAnswer(String service, int code) {
    return '$service không phản hồi ($code).';
  }

  @override
  String get youTubeSaidNo =>
      'YouTube từ chối. Kiểm tra tài khoản Google của bạn là người dùng thử của dự án Quando.';

  @override
  String get event => 'Sự kiện';

  @override
  String eventEnds(String title) {
    return '$title (kết thúc)';
  }

  @override
  String foundSoundsDevices(int s, int d) {
    return 'Tìm thấy $s âm thanh và $d thiết bị.';
  }

  @override
  String get sentCheckDevices => 'Đã gửi. Hãy kiểm tra các thiết bị khác.';

  @override
  String sentTo(String name) {
    return 'Đã gửi đến $name.';
  }

  @override
  String get zapierHowTo =>
      'Trong Zapier, tạo một Zap bắt đầu bằng “Webhooks by Zapier → Catch Hook”, rồi dán URL của nó vào đây.';

  @override
  String get catchHookUrl => 'URL Catch Hook';

  @override
  String get iftttHowTo =>
      'Trong IFTTT, tạo một applet bắt đầu bằng “Webhooks → Receive a web request with a JSON payload”. Dùng cùng tên sự kiện ở đây. Khóa của bạn ở ifttt.com/maker_webhooks/settings.';

  @override
  String get eventName => 'Tên sự kiện';

  @override
  String get webhooksKey => 'Khóa Webhooks';

  @override
  String get webhookHowTo => 'Quando? gửi JSON POST đến địa chỉ này.';

  @override
  String get connectionsSentence =>
      'Báo cho ứng dụng và thiết bị khác khi báo thức reo, bị tắt hoặc báo lại.';

  @override
  String get pushWhenRings => 'Gửi thông báo khi báo thức reo';

  @override
  String get pushWhenRingsHint => 'Đến điện thoại, máy tính bảng, đồng hồ hoặc máy tính khác của bạn';

  @override
  String get yourUserKey => 'Khóa người dùng của bạn';

  @override
  String get appToken => 'Token ứng dụng';

  @override
  String get soundAndDevicesHeading => 'ÂM THANH VÀ THIẾT BỊ';

  @override
  String get loading => 'Đang tải…';

  @override
  String get loadFromPushover => 'Tải từ Pushover';

  @override
  String get soundItPlays => 'Âm thanh phát ra';

  @override
  String get myPushoverDefault => 'Mặc định Pushover của tôi';

  @override
  String get pushoverOwnSounds => 'Âm thanh riêng của bạn sẽ hiện ở đây sau khi tải lên pushover.net/sounds.';

  @override
  String get allMyDevices => 'Tất cả thiết bị của tôi';

  @override
  String get pushoverOnThisPhone =>
      'Cài ứng dụng Pushover trên điện thoại này nữa, nó sẽ reo ở đây bằng âm Pushover của bạn.';

  @override
  String get priority => 'Mức ưu tiên';

  @override
  String get priorityNormal => 'Bình thường';

  @override
  String get priorityHigh => 'Cao: bỏ qua giờ yên lặng';

  @override
  String get priorityEmergency => 'Khẩn cấp: lặp lại đến khi xác nhận';

  @override
  String get sending => 'Đang gửi…';

  @override
  String get sendATest => 'Gửi thử';

  @override
  String get findUserKey => 'Tìm khóa người dùng của tôi';

  @override
  String get makeAppToken => 'Tạo token ứng dụng';

  @override
  String get webhooksHeading => 'ZAPIER, IFTTT VÀ WEBHOOK';

  @override
  String get webhooksExplain =>
      'Khởi động bất cứ thứ gì khi báo thức reo hoặc bạn tắt nó: bật đèn, ghi giờ thức dậy, nhắn tin cho ai đó.';

  @override
  String get sendWhenAlarm => 'Gửi khi báo thức:';

  @override
  String get pauseOnShabbat => 'Tạm dừng vào Shabbat và ngày lễ';

  @override
  String get pauseOnShabbatHint => 'Không gửi gì cho báo thức trong khoảng từ thắp nến đến Havdalah';

  @override
  String get webhookPayloadNote =>
      'Mỗi tin nhắn gồm: event (ring, stopped, snoozed, auto_stopped), title, body, time, shabbat và snoozes. Các khóa ở lại trên điện thoại này.';

  @override
  String get today => 'Hôm nay';

  @override
  String get tomorrow => 'Ngày mai';

  @override
  String get notAWebAddress => 'Đó có vẻ không phải địa chỉ web bắt đầu bằng https://';

  @override
  String get language => 'Ngôn ngữ';

  @override
  String get phoneLanguage => 'Ngôn ngữ của điện thoại';

  @override
  String get ringQuote => 'Nếu không phải bây giờ, thì khi nào?';

  @override
  String get ringQuoteBy => 'Hillel';

  @override
  String get quotesTitle => 'Trích dẫn về thời gian';

  @override
  String get quotesHint => 'Chọn nguồn trích dẫn. Mỗi buổi trong ngày một câu; chạm vào câu để xem câu khác.';

  @override
  String get quotesOff => 'Tắt';

  @override
  String get quoteSongs => 'Bài hát';

  @override
  String get quoteMovies => 'Phim';

  @override
  String get quoteLiterature => 'Sách và thơ';

  @override
  String get quoteTanakh => 'Tanakh (Kinh Thánh Hebrew)';

  @override
  String get quoteSages => 'Talmud và các hiền triết';

  @override
  String get quoteSpeeches => 'Bài phát biểu nổi tiếng';

  @override
  String get quotePhilosophy => 'Triết gia';

  @override
  String get quoteProverbs => 'Tục ngữ và châm ngôn';

  @override
  String get quotesAlso => 'Hiển thị thêm';

  @override
  String get quoteCarnaval => 'Lễ hội Carnaval';

  @override
  String get quoteCarnavalHint => 'Bài hát và câu nói trong dịp Carnaval ở Brazil';

  @override
  String get quoteNearMe => 'Gần tôi';

  @override
  String get quoteNearMeHint => 'Nhà thơ và ngày lễ nơi bạn ở, theo múi giờ và thành phố Shabbat';

  @override
  String get quoteSiddur => 'Siddur (sách kinh)';

  @override
  String weeklyParasha(String name) {
    return 'Parashat $name';
  }

  @override
  String poweredBy(String name) {
    return 'chạy trên $name';
  }

  @override
  String get syncTitle => 'Đồng bộ các thiết bị của tôi';

  @override
  String get syncHint => 'Đăng nhập bằng Google để báo thức và cài đặt giống nhau trên mọi thiết bị của bạn.';

  @override
  String syncOn(String email) {
    return 'On · $email';
  }

  @override
  String get syncWorking => 'Connecting…';

  @override
  String get syncNotAllowed => 'This Google account can\'t sync.';

  @override
  String get syncFailed => 'Không kết nối được. Chạm để thử lại.';

  @override
  String get syncStop => 'Stop syncing';

  @override
  String get syncNotSetUp => 'Bản này chưa thiết lập đồng bộ.';

  @override
  String get ringTheseAfterAll => 'Vẫn cho đổ chuông';

  @override
  String skipTheseDay(int n) {
    return 'Bỏ qua $n báo thức này hôm nay';
  }

  @override
  String turnOffNamed(String name) {
    return 'Tắt “$name”';
  }

  @override
  String turnOnNamed(String name) {
    return 'Bật “$name”';
  }

  @override
  String turnedOffNamed(String name) {
    return 'Đã tắt “$name”';
  }

  @override
  String removeTimeFrom(String time, String name) {
    return 'Xóa “$time” khỏi “$name”';
  }

  @override
  String removedTimeFrom(String time, String name) {
    return 'Đã xóa “$time” khỏi “$name”';
  }

  @override
  String get moveToGroup => 'Chuyển vào nhóm';

  @override
  String inGroupMove(String group) {
    return 'Trong “$group”, chuyển';
  }

  @override
  String movedToGroup(String group) {
    return 'Đã chuyển vào “$group”';
  }

  @override
  String deleteNamed(String name) {
    return 'Xóa “$name”';
  }

  @override
  String get signInWithGoogle => 'Đăng nhập bằng Google';

  @override
  String get signOut => 'Sign out';

  @override
  String get signInWithEmail => 'Đăng nhập bằng email';

  @override
  String get signIn => 'Sign in';

  @override
  String get createAccount => 'Tạo tài khoản';

  @override
  String get haveAccount => 'Tôi đã có tài khoản';

  @override
  String get forgotPassword => 'Quên mật khẩu?';

  @override
  String get email => 'Email';

  @override
  String get password => 'Password';

  @override
  String get passwordResetSent => 'Chúng tôi đã gửi cho bạn liên kết để chọn mật khẩu mới.';

  @override
  String emailCheckInbox(String email) {
    return 'Chúng tôi đã gửi liên kết tới $email. Hãy mở liên kết, rồi quay lại và chạm “Tôi đã xác nhận”.';
  }

  @override
  String get emailConfirmed => 'Tôi đã xác nhận';

  @override
  String get emailNotYet => 'Chưa xác nhận. Hãy mở liên kết trong email trước.';

  @override
  String get emailSendAgain => 'Gửi lại email';

  @override
  String get emailSentAgain => 'Đã gửi. Hãy kiểm tra hộp thư đến và thư rác.';

  @override
  String get emailInvalid => 'Đây không giống một địa chỉ email.';

  @override
  String get emailWrong => 'Email hoặc mật khẩu không đúng.';

  @override
  String get emailInUse =>
      'Đã có tài khoản với email này. Hãy đăng nhập, hoặc dùng Google nếu bạn đã tạo bằng Google.';

  @override
  String get passwordWeak => 'Hãy chọn mật khẩu có ít nhất 6 ký tự.';

  @override
  String get emailNotSwitchedOn => 'Đăng nhập bằng email chưa được bật.';

  @override
  String get tooManyTries => 'Thử quá nhiều lần. Hãy chờ vài phút.';

  @override
  String get spotifyLibrary => 'Spotify';

  @override
  String get spotifyLibrarySignIn => 'Danh sách phát, bài đã thích và tìm kiếm';

  @override
  String get spotifyLibraryOn => 'Đã kết nối · giữ để đăng xuất';

  @override
  String spotifyLoginError(String reason) {
    return 'Đăng nhập Spotify không thành công: $reason';
  }

  @override
  String googleSignInError(String reason) {
    return 'Đăng nhập Google không thành công: $reason';
  }

  @override
  String get searchSongsHint => 'Tìm bài hát, nghệ sĩ, danh sách phát';

  @override
  String nothingFound(String query) {
    return 'Không tìm thấy gì cho “$query”.';
  }

  @override
  String get deliveryTitle => 'Cách thông báo';

  @override
  String get deliveryLocal => 'Âm thanh tại máy';

  @override
  String get deliveryBoth => 'Cả hai';

  @override
  String get deliveryConnect => 'Kết nối Pushover';

  @override
  String get deliveryLoadFailed => 'Không tải được âm thanh và thiết bị. Hãy thử lại.';

  @override
  String get deliveryBothHint => 'Âm thanh tại máy vẫn phát nếu Pushover lỗi.';

  @override
  String get deliveryPushHint => 'Chỉ Pushover. Thiết bị này phải trực tuyến khi đến giờ.';

  @override
  String get deliveryFallback => 'Giữ âm thanh tại máy nếu Pushover ngắt kết nối hoặc tạm dừng.';

  @override
  String get deliveryReset => 'Dùng cài đặt hiện có';

  @override
  String get beforeShabbat => 'Trước Shabbat';

  @override
  String get preparationReminders => 'Nhắc nhở chuẩn bị';

  @override
  String get skipThisWeek => 'Bỏ qua tuần này';

  @override
  String get restoreThisWeek => 'Khôi phục tuần này';

  @override
  String get allAlarms => 'All alarms';

  @override
  String get timesAndSound => 'Giờ & âm thanh';

  @override
  String get changeCity => 'Change city';

  @override
  String get useMyLocation => 'Dùng vị trí của tôi';

  @override
  String get locationUnavailable => 'Vị trí tạm thời không khả dụng. Hãy thử lại hoặc chọn một thành phố.';

  @override
  String get locationReview => 'Xác nhận vị trí này';

  @override
  String get locationDeviceOnly =>
      'Vị trí này chỉ được lưu trên thiết bị này. Hãy kiểm tra múi giờ và cài đặt Israel trước khi dùng các giờ này.';

  @override
  String timesIn(String city, String zone) {
    return '$city · $zone · giờ của thành phố';
  }

  @override
  String get preparationOff => 'Nhắc nhở chuẩn bị đang tắt. Havdalah và các báo thức thông thường không đổi.';

  @override
  String get preparationSkipped =>
      'Nhắc nhở chuẩn bị tuần này được bỏ qua. Cài đặt hằng tuần của bạn vẫn được giữ.';

  @override
  String get shabbatControls => 'Điều khiển Shabbat';

  @override
  String get duringAfterShabbat => 'Trong / sau Shabbat';

  @override
  String locationCoordinates(String latitude, String longitude) {
    return 'Vĩ độ $latitude · kinh độ $longitude';
  }

  @override
  String get currentLocation => 'Vị trí hiện tại';

  @override
  String get testPushoverSound => 'Thử âm thanh trên Pushover';

  @override
  String get pushoverSoundTestHint =>
      'Phát âm thanh đã chọn trên các thiết bị Pushover bạn đã chọn. Cài đặt im lặng và giờ yên tĩnh vẫn được áp dụng.';

  @override
  String get pushoverShareDevices => 'Chia sẻ thông tin đăng nhập với thiết bị của tôi';

  @override
  String get pushoverShareHint =>
      'Khóa người dùng Pushover và mã thông báo ứng dụng của bạn có thể đi theo tài khoản đã đăng nhập trong Quando? và Matai?.';

  @override
  String get pushoverShareQueued => 'Thông tin đăng nhập đang chờ gửi tới các thiết bị đã đăng nhập của bạn.';

  @override
  String get pushoverShareSignIn =>
      'Đăng nhập cùng một tài khoản ứng dụng trên mỗi thiết bị để chia sẻ thông tin đăng nhập Pushover.';

  @override
  String get smartHomeHeading => 'Smart home';

  @override
  String get smartHomeHint =>
      'Chạy trực tiếp các cảnh Tuya, hoặc kết nối tự động hóa Home Assistant hay Node-RED của riêng bạn.';

  @override
  String get shareServices => 'Chia sẻ kết nối dịch vụ';

  @override
  String get shareServicesHint =>
      'Dùng cùng một tài khoản ứng dụng trên các thiết bị để chia sẻ kết nối Pushover, Tuya, thư viện Spotify và tự động hóa. YouTube và quyền của thiết bị vẫn có thể cần được duyệt trên từng thiết bị.';

  @override
  String get tuyaSetupHint =>
      'Dùng dự án nhà phát triển Tuya đã liên kết của bạn. Nhập trung tâm dữ liệu, Access ID, Access Secret và UID hiển thị trong “Link App Account”. Không cần Home Assistant.';

  @override
  String get tuyaDataCenter => 'Data center';

  @override
  String get tuyaUserId => 'UID của tài khoản đã liên kết';

  @override
  String get tuyaAccessId => 'Access ID / Client ID';

  @override
  String get tuyaAccessSecret => 'Access Secret / Client Secret';

  @override
  String get tuyaLoadScenes => 'Load scenes';

  @override
  String get tuyaNoScenes =>
      'Không tìm thấy cảnh Tap-to-Run khả dụng. Hãy kiểm tra tài khoản đã liên kết, trung tâm dữ liệu và quyền API cảnh.';

  @override
  String get tuyaRunNow => 'Chạy cảnh ngay';

  @override
  String get tuyaRunConfirm => 'Chạy cảnh này trên các thiết bị Tuya của bạn ngay bây giờ?';

  @override
  String get tuyaSent => 'Tuya đã chấp nhận lệnh cảnh. Hãy kiểm tra các thiết bị của bạn.';

  @override
  String get tuyaFailed =>
      'Tuya không thể hoàn tất yêu cầu. Hãy kiểm tra quyền của dự án, trung tâm dữ liệu và gói đăng ký. Lỗi:';

  @override
  String get tuyaAlarmScene => 'Cảnh Tuya khi báo thức này đổ chuông';

  @override
  String get homeAssistantHowTo =>
      'Tạo một tự động hóa Home Assistant với trình kích hoạt Webhook nhận POST và JSON. Dán URL của nó vào đây. Dùng sự kiện báo thức (ring, stopped, snoozed hoặc auto_stopped) để chọn hành động. Thiết bị mới nhận kết nối này ở trạng thái tắt.';

  @override
  String get nodeRedHowTo =>
      'Dùng một nút HTTP In của Node-RED nhận POST, tiếp theo là tự động hóa của bạn và một nút HTTP Response. Dán điểm cuối vào đây. Hỗ trợ hub HTTP cục bộ và điểm cuối HTTPS.';

  @override
  String get smartHomeConnect => 'Kết nối dịch vụ nhà thông minh';

  @override
  String get automationTestHint => 'Khi thử, tự động hóa đã kết nối sẽ chạy ngay.';

  @override
  String get smartHomeDeviceOn => 'Chạy hành động báo thức nhà thông minh trên thiết bị này';

  @override
  String get smartHomeDeviceHint =>
      'Chọn một thiết bị để chạy các tự động hóa của bạn. Các kết nối được chia sẻ; công tắc này chỉ áp dụng cho thiết bị này.';

  @override
  String get smartHomeDeviceOff =>
      'Hành động báo thức đang tắt trên thiết bị này. Hãy bật trong Kết nối; thử cảnh thủ công vẫn hoạt động.';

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
  String get weatherSwipeHint => 'Vuốt giữa bầu trời và thời tiết';

  @override
  String get parashaHeading => 'Parashah hằng tuần';

  @override
  String get dailyStudyHeading => 'Học mỗi ngày';

  @override
  String get courseDaf => 'Daf Yomi';

  @override
  String get courseRambam1 => 'Rambam · 1 chương/ngày';

  @override
  String get courseRambam3 => 'Rambam · 3 chương/ngày';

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
  String get moonAlwaysUp => 'Mặt trăng trên đường chân trời cả ngày';

  @override
  String get moonAlwaysDown => 'Mặt trăng dưới đường chân trời cả ngày';

  @override
  String get noRiseToday => 'Hôm nay không mọc';

  @override
  String get noSetToday => 'No set today';

  @override
  String get moonNew => 'New moon';

  @override
  String get moonWaxingCrescent => 'Trăng lưỡi liềm đầu tháng';

  @override
  String get moonFirstQuarter => 'Trăng bán nguyệt đầu tháng';

  @override
  String get moonWaxingGibbous => 'Trăng khuyết đầu tháng';

  @override
  String get moonFull => 'Full moon';

  @override
  String get moonWaningGibbous => 'Trăng khuyết cuối tháng';

  @override
  String get moonLastQuarter => 'Last quarter';

  @override
  String get moonWaningCrescent => 'Trăng lưỡi liềm cuối tháng';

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
  String get weatherThunder => 'Dông';

  @override
  String get weatherUnavailable => 'Thời tiết tạm thời không khả dụng';

  @override
  String get weatherCached => 'Dự báo đã lưu';

  @override
  String get weatherUpdated => 'Updated';

  @override
  String get weatherForecast => 'Forecast';

  @override
  String get weatherThunderExpected => 'Dự báo có dông';

  @override
  String get learningUnavailable => 'Kết nối để tải lịch học của tháng này';

  @override
  String get festivalReading => 'Bài đọc Torah ngày lễ';

  @override
  String get learningCalendarSource => 'Lịch học · Hebcal · CC BY 4.0';

  @override
  String get weatherSource => 'Dự báo · MET Norway · CC BY 4.0';

  @override
  String get weatherConsent => 'Thời tiết cho thành phố bạn đã chọn. Dùng tọa độ đã làm tròn với MET Norway.';

  @override
  String get learningConsent =>
      'Lịch học Rambam và các lịch khác được tải từ Hebcal và lưu để dùng ngoại tuyến.';

  @override
  String get homeRefresh => 'Refresh';

  @override
  String get skyTimezone => 'My timezone';

  @override
  String get skyShabbat => 'Shabbat city';

  @override
  String get skyReferenceCity => 'Thành phố tham chiếu múi giờ';

  @override
  String get skyChooseCity => 'Chọn thành phố cho bầu trời';

  @override
  String get skyCityExplain =>
      'Mặt trời và Mặt trăng dùng tọa độ của thành phố này. Thành phố Shabbat và múi giờ báo thức vẫn giữ như bạn đã chọn.';

  @override
  String get skySun => 'Sun today';

  @override
  String get skyMoon => 'Moon today';

  @override
  String get moonAboveHorizon => 'Mặt trăng trên đường chân trời';

  @override
  String get moonBelowHorizon => 'Mặt trăng dưới đường chân trời';

  @override
  String get moonNextNew => 'Trăng non tiếp theo';

  @override
  String get moonNextFull => 'Trăng tròn tiếp theo';

  @override
  String get locationServicesOff =>
      'Dịch vụ định vị đang tắt. Hãy bật trong Cài đặt hoặc chọn một thành phố.';

  @override
  String get locationDenied =>
      'Quyền truy cập vị trí đã bị từ chối. Hãy cho phép trong Cài đặt hoặc chọn một thành phố.';

  @override
  String get locationTimedOut =>
      'Chưa xác định được vị trí. Trên Mac, hãy để Wi-Fi bật và thử lại, hoặc chọn một thành phố.';

  @override
  String get locationTimeZoneUnavailable =>
      'Hãy dùng một thành phố trong múi giờ đã chọn, hoặc theo múi giờ của thiết bị trước khi dùng vị trí.';

  @override
  String get locationSettings => 'Mở cài đặt vị trí';

  @override
  String get locationLooking => 'Đang xác định vị trí…';

  @override
  String get skyMoonDisplay => 'Hiện Mặt trăng: giờ mọc, lặn và pha';

  @override
  String get tuyaConsumerPending =>
      'Đăng nhập bằng tài khoản chưa có trong bản này. Nếu bạn đã có dự án nhà phát triển Tuya, hãy dùng thiết lập nâng cao.';

  @override
  String get tuyaAdvanced => 'Thiết lập nâng cao';

  @override
  String get tuyaSignInTitle => 'Đăng nhập bằng tài khoản Smart Life';

  @override
  String get tuyaSignInHint =>
      'Dùng cùng quốc gia, email hoặc số điện thoại và mật khẩu như trong ứng dụng Smart Life hoặc Tuya Smart. Tài khoản phải được liên kết với dự án Tuya của bạn. Mật khẩu chỉ gửi đến Tuya và không bao giờ được lưu.';

  @override
  String get tuyaCountryCode => 'Mã quốc gia (Brazil 55, Mỹ 1)';

  @override
  String get tuyaAccount => 'Email hoặc số điện thoại Smart Life';

  @override
  String get tuyaPassword => 'Mật khẩu Smart Life';

  @override
  String get tuyaSignIn => 'Đăng nhập và tải kịch bản';

  @override
  String get tuyaRelayUrl => 'Địa chỉ relay Tuya của Quando (https)';

  @override
  String get tuyaRelayHint =>
      'Dùng quốc gia, email hoặc số điện thoại và mật khẩu của tài khoản Smart Life hoặc Tuya Smart. Chúng chỉ được gửi một lần đến relay Tuya của Quando và không được lưu. Bạn cần đăng nhập tài khoản Quando.';

  @override
  String get tuyaGoogleHint =>
      'Đăng nhập Smart Life bằng Google hoặc Apple? Trong Smart Life, chạm “Quên mật khẩu” để đặt mật khẩu, rồi dùng ở đây.';

  @override
  String get tuyaLinked => 'Đã liên kết tài khoản Smart Life';

  @override
  String get tuyaUnlink => 'Hủy liên kết';

  @override
  String get tuyaNeedsAccount => 'Hãy đăng nhập tài khoản Quando trong Cài đặt trước.';

  @override
  String get roshHodeshHeading => 'Rosh Hodesh';

  @override
  String get roshHodeshExplain =>
      'Hiện trên Trang chủ ngày đầu hoặc hai ngày đầu của tháng Do Thái tiếp theo.';

  @override
  String get roshHodeshNext => 'Rosh Hodesh tiếp theo';

  @override
  String get roshHodeshBegins => 'Bắt đầu lúc hoàng hôn ngày';

  @override
  String get openParashaSefaria => 'Đọc phần Torah này trên Sefaria';

  @override
  String get skyMyLocation => 'My location';

  @override
  String get skyLocationLocalTimes =>
      'Giờ của bầu trời dùng múi giờ của vị trí này. Múi giờ báo thức và thành phố Shabbat không đổi. Chỉ lưu trên thiết bị này.';

  @override
  String get musicRingDurationHint =>
      'Phát nhạc theo thời lượng chuông của báo thức này và dừng khi nhấn Dừng hoặc Báo lại.';

  @override
  String get musicBackupPlaying => 'Không thể bắt đầu nhạc. Âm báo thức cục bộ đang phát.';

  @override
  String desktopMusicConnect(String service) {
    return 'Kết nối ứng dụng $service';
  }

  @override
  String desktopMusicOn(String service) {
    return 'Đã kết nối $service · giữ để ngắt';
  }

  @override
  String get musicSongs => 'Bài hát';

  @override
  String get noMusicSongs => 'Không tìm thấy bài hát trong thư viện Nhạc.';

  @override
  String serviceConnectUnavailable(String service) {
    return 'Thêm liên kết $service · mở sau báo thức';
  }

  @override
  String get soundCloudWidgetNote => 'Thêm liên kết công khai';

  @override
  String get youtubePlayerHint =>
      'YouTube phát video trong trình phát hiển thị. Nếu bị ẩn hoặc không thể phát, báo thức cục bộ tiếp tục.';

  @override
  String get musicPreviewFailed =>
      'Không thể phát âm thanh này. Kiểm tra kết nối hoặc thử bài hát hay đài khác.';

  @override
  String get skyMoonPhase => 'Pha Mặt Trăng';

  @override
  String get skyMoonDetailsDisplay => 'Thêm trang pha Mặt Trăng';

  @override
  String get skyMoonDetailsHint => 'Vuốt đến đó hoặc chạm vào thẻ Mặt Trăng bất cứ lúc nào';

  @override
  String get moonRises => 'Mọc';

  @override
  String get moonSets => 'Lặn';

  @override
  String moonLunarDay(int day) {
    return 'Ngày $day trên 29,5 của tháng âm lịch này';
  }

  @override
  String get moonDetailsOpen => 'Mở pha Mặt Trăng';

  @override
  String get musicPlaylists => 'Danh sách nhạc';

  @override
  String get videoPlaylists => 'Danh sách video';

  @override
  String get likedVideos => 'Video đã thích';

  @override
  String get wholePlaylist => 'Thức dậy với cả danh sách';

  @override
  String get noSongsInPlaylist => 'Không có bài nào phát được ở đây.';

  @override
  String get hebrewNamesHeading => 'Cách viết tên parasha và tháng';

  @override
  String get hebrewNamesIsraeli => 'Israel';

  @override
  String get hebrewNamesAshkenazi => 'Ashkenazi';

  @override
  String pickFromService(String service) {
    return 'Chọn từ $service của tôi';
  }

  @override
  String get weatherTonight => 'Tối nay';

  @override
  String get weatherTomorrowMorning => 'Sáng mai';

  @override
  String weatherUntilAbout(String time) {
    return 'đến khoảng $time';
  }

  @override
  String get weatherSunBehindClouds => 'Mặt trời sau mây';

  @override
  String get keysLockTitle => 'Khóa trên các thiết bị của bạn';

  @override
  String get keysLockOff =>
      'Khóa dịch vụ của bạn ở lại trên thiết bị này. Chọn cụm mật khẩu đồng bộ để gửi chúng, đã mã hóa, sang các thiết bị khác.';

  @override
  String get keysLockOn =>
      'Khóa dịch vụ của bạn được mã hóa bằng cụm mật khẩu đồng bộ trước khi rời thiết bị này. Không ai khác, kể cả Google, đọc được.';

  @override
  String get keysLockWaiting =>
      'Khóa từ thiết bị khác của bạn đã đến đây và đang bị khóa. Nhập cụm mật khẩu đồng bộ để mở.';

  @override
  String get keysSetPassphrase => 'Chọn cụm mật khẩu';

  @override
  String get keysChangePassphrase => 'Đổi cụm mật khẩu';

  @override
  String get keysUnlock => 'Mở khóa';

  @override
  String get keysStartOver => 'Quên rồi? Bắt đầu lại';

  @override
  String get keysStartOverHint =>
      'Bắt đầu lại sẽ gửi khóa của thiết bị này với cụm mật khẩu mới. Các thiết bị khác sẽ hỏi cụm mới.';

  @override
  String get keysPassphrase => 'Cụm mật khẩu đồng bộ';

  @override
  String get keysPassphraseAgain => 'Nhập lại';

  @override
  String keysPassphraseShort(int count) {
    return 'Dùng ít nhất $count ký tự.';
  }

  @override
  String get keysPassphraseMismatch => 'Hai lần nhập không khớp.';

  @override
  String get keysPassphraseWrong => 'Cụm mật khẩu này không mở được các khóa này.';

  @override
  String get keysPassphraseNote =>
      'Hãy ghi lại: nếu quên, không ai khôi phục được và bạn sẽ phải nhập lại khóa.';

  @override
  String get keysShareNeedsPassphrase =>
      'Hãy chọn cụm mật khẩu đồng bộ trước, trong Khóa trên các thiết bị của bạn.';

  @override
  String get settingsAlarmDefaults => 'Mặc định cho báo thức';

  @override
  String get settingsPlacesTime => 'Địa điểm & thời gian';

  @override
  String get settingsLook => 'Giao diện, ngôn ngữ & trích dẫn';

  @override
  String get settingsAbout => 'About';

  @override
  String get defaultForNewAlarms => 'Mặc định cho báo thức mới';

  @override
  String get preview => 'Preview';

  @override
  String atClock(String time) {
    return 'at $time';
  }

  @override
  String get connectACalendar => 'Kết nối lịch';

  @override
  String get newFromReadyMade => 'Từ mẫu có sẵn';

  @override
  String get newFromReadyMadeHint =>
      'Bình minh, hoàng hôn và các báo thức khác đã được thiết lập sẵn cho bạn';

  @override
  String get calendarSourcesIntro =>
      'Quando? có thể reo trước và sau các sự kiện trong lịch của bạn. Chọn lịch lấy từ đâu.';

  @override
  String get deviceCalendarsHeading => 'TRÊN THIẾT BỊ NÀY';

  @override
  String get deviceCalendarsTitle => 'Ứng dụng lịch của thiết bị này';

  @override
  String get deviceCalendarsHint =>
      'Mọi tài khoản trên máy: Google, Samsung, Outlook, iCloud và các lịch chỉ lưu tại đây.';

  @override
  String get googleCalendarHeading => 'GOOGLE LỊCH';

  @override
  String get googleCalendarSignIn =>
      'Đăng nhập bằng Google để đọc lịch trực tiếp từ Google, kể cả khi tài khoản Google không có trên thiết bị này.';

  @override
  String googleCalendarSignedIn(String email) {
    return 'Đã đăng nhập: $email';
  }

  @override
  String get googleCalendarSignOut => 'Đăng xuất';

  @override
  String get googleCalendarNotHere =>
      'Thiết bị này chưa hỗ trợ đăng nhập Google. Hãy thêm tài khoản Google trong cài đặt thiết bị (Lịch › Tài khoản), các lịch sẽ hiện trong mục thiết bị này.';

  @override
  String get googleCalendarUnreachable =>
      'Hiện không kết nối được Google Lịch. Báo thức đã đặt từ đó vẫn reo.';

  @override
  String get googleCalendarTwiceHint =>
      'Các lịch của cùng tài khoản Google mà thiết bị đã hiển thị sẽ tắt lúc đầu, để không gì reo hai lần.';

  @override
  String get timersTitle => 'Hẹn giờ';

  @override
  String get timerStopwatch => 'Bấm giờ';

  @override
  String get timerCountdown => 'Đếm ngược';

  @override
  String get timerSequence => 'Sẵn sàng';

  @override
  String get timerStopwatchSub => 'Đếm lên, có vòng';

  @override
  String get timerCountdownSub => 'Đếm ngược, reo khi về không';

  @override
  String get timerSequenceSub => 'Xuất phát và mốc bằng giọng nói';

  @override
  String get timerStart => 'Bắt đầu';

  @override
  String get timerPause => 'Tạm dừng';

  @override
  String get timerResume => 'Tiếp tục';

  @override
  String get timerReset => 'Đặt lại';

  @override
  String get timerLap => 'Vòng';

  @override
  String get timerTimesUp => 'Hết giờ';

  @override
  String get timerSetTime => 'Đặt thời gian';

  @override
  String get timerMinutes => 'Phút';

  @override
  String get timerSeconds => 'Giây';

  @override
  String get seqOnYourMarks => 'Vào vị trí';

  @override
  String get seqGetSet => 'Sẵn sàng';

  @override
  String get seqGo => 'Chạy!';

  @override
  String get seqFinish => 'Hết giờ!';

  @override
  String get seqReady => 'Sẵn sàng';

  @override
  String get seqSettings => 'Cài đặt';

  @override
  String get seqStartCalls => 'Lời hô trước khi xuất phát';

  @override
  String get seqStartCallsHelp => 'Được nói to trước khi Chạy, đếm ngược từ lúc xuất phát.';

  @override
  String seqCallBefore(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: 'Trước $n giây');
    return '$_temp0';
  }

  @override
  String get seqAddCall => 'Thêm lời hô';

  @override
  String get seqCallText => 'Nói gì';

  @override
  String get seqGoText => 'Lúc bắt đầu, nói';

  @override
  String get seqFinishText => 'Lúc kết thúc, nói';

  @override
  String get seqLength => 'Độ dài';

  @override
  String get seqNoLimit => 'Không giới hạn';

  @override
  String get seqSayEvery => 'Đọc giờ mỗi';

  @override
  String get seqOff => 'Tắt';

  @override
  String seqEverySeconds(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: '$n giây');
    return '$_temp0';
  }

  @override
  String seqEveryMinutes(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: '$n phút');
    return '$_temp0';
  }

  @override
  String get seqFinalCount => 'Đếm ngược những giây cuối';

  @override
  String get seqMarks => 'Các mốc của bạn';

  @override
  String get seqAddMark => 'Thêm mốc';

  @override
  String seqMarkAt(String time) {
    return 'Lúc $time';
  }

  @override
  String get seqSpeak => 'Nói thành tiếng';

  @override
  String get seqBeeps => 'Tiếng bíp và rung';

  @override
  String get seqSayRemaining => 'Đọc thời gian còn lại, không phải đã trôi qua';

  @override
  String get seqPresets => 'Mẫu có sẵn';

  @override
  String get seqPresetRace => 'Xuất phát cuộc đua';

  @override
  String get seqPresetSprint => 'Nỗ lực 30 giây';

  @override
  String get seqPresetRound => 'Hiệp 1 phút';

  @override
  String get seqHintNoLimit => 'Sau Chạy, nó đếm lên cho đến khi bạn dừng.';

  @override
  String get seqHintLength => 'Sau Chạy, nó đếm ngược về không.';

  @override
  String get seqWords => 'Từ';

  @override
  String get homeEdit => 'Arrange home';

  @override
  String get homeEditHint => 'Kéo tay cầm để di chuyển thẻ, thu gọn hoặc đổi kích thước thẻ.';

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
  String get homeBlockSky => 'MẶT TRỜI, MẶT TRĂNG VÀ THỜI TIẾT';

  @override
  String get homeBlockQuick => 'QUICK ALARMS';

  @override
  String get homeBlockShabbat => 'SHABBAT VÀ NGÀY LỄ';

  @override
  String get homePlaceTitle => 'Thành phố cho bầu trời';

  @override
  String nextAlarmLine(String title, String time) {
    return 'Báo thức tiếp theo · $title $time';
  }

  @override
  String get showAllAlarms => 'Hiện tất cả các ngày';

  @override
  String get noAlarmsThatDay => 'Không có gì đổ chuông vào ngày này';

  @override
  String get homeClockSize => 'Đồng hồ trên màn hình chính';

  @override
  String get sizeSmall => 'Nhỏ';

  @override
  String get sizeMedium => 'Vừa';

  @override
  String get sizeLarge => 'Lớn';

  @override
  String get homeLayout => 'Bố cục màn hình chính';

  @override
  String get homeLayoutClassic => 'Cổ điển';

  @override
  String get homeLayoutCards => 'Thẻ';

  @override
  String get homeCardsHint =>
      'Kéo thẻ để di chuyển. Kéo cạnh hoặc góc để đổi kích thước, hoặc chọn kích thước.';

  @override
  String get homeAddCard => 'Thêm thẻ';

  @override
  String get homeOnHome => 'Trên màn hình';

  @override
  String get homeRemoveCard => 'Gỡ';

  @override
  String get cardNext => 'Báo thức tiếp theo';

  @override
  String get cardClock => 'Đồng hồ và ngày';

  @override
  String get cardSky => 'Mặt trời, mặt trăng và thời tiết';

  @override
  String get cardMoon => 'Mặt trăng';

  @override
  String get cardWeather => 'Thời tiết';

  @override
  String get cardSkyLiving => 'Living sky';

  @override
  String get cardSkyBand => 'Horizon band';

  @override
  String get cardSkyRing => 'Day ring';

  @override
  String get cardSkyTimeline => 'Timeline';

  @override
  String get cardAlarms => 'Báo thức của bạn';

  @override
  String get cardQuick => 'Báo thức nhanh';

  @override
  String get cardTools => 'Bấm giờ, đếm ngược và chuẩn bị';

  @override
  String get cardWorld => 'Đồng hồ thế giới';

  @override
  String get cardWeek => 'Tuần này';

  @override
  String get cardShabbat => 'Shabbat và ngày lễ';

  @override
  String get ringAtEventReminders => 'Reo vào lời nhắc của chính sự kiện';

  @override
  String get ringAtEventRemindersHint =>
      'Lời nhắc trong ứng dụng lịch sẽ reo to tại đây như báo thức, bằng âm thanh của báo thức này.';

  @override
  String get atEventReminders => 'vào lời nhắc của sự kiện';

  @override
  String get everyEventReminderLoud => 'Reo to vào lời nhắc của mọi sự kiện';

  @override
  String get loudNotificationsHeading => 'THÔNG BÁO LỊCH THẬT TO';

  @override
  String get loudNotificationsTitle => 'Cho thông báo lịch reo thật to';

  @override
  String get loudNotificationsHint =>
      'Khi ứng dụng lịch hiện lời nhắc, Quando? sẽ reo như báo thức, kể cả khi điện thoại để im lặng.';

  @override
  String get loudNotificationsDisclosureTitle => 'Cho phép Quando? đọc thông báo lịch?';

  @override
  String get loudNotificationsDisclosure =>
      'Để reo to lời nhắc lịch, Quando? cần quyền truy cập thông báo. Ứng dụng chỉ xem thông báo từ các ứng dụng lịch bạn chọn, đọc tiêu đề và nội dung ngay trên điện thoại này để hiện trên báo thức, và không bao giờ lưu hay gửi đi đâu. Bạn có thể tắt bất cứ lúc nào.';

  @override
  String get loudNotificationsAgree => 'Đồng ý và tiếp tục';

  @override
  String get loudNotificationsNoAccess =>
      'Quyền truy cập thông báo đang tắt. Hãy bật Quando? trong danh sách mở ra.';

  @override
  String get loudNotificationsAllow => 'Cho phép';

  @override
  String get loudNotificationsNoApps => 'Không tìm thấy ứng dụng lịch được hỗ trợ trên điện thoại này.';

  @override
  String get loudNotificationsTwiceNote => 'Sự kiện đã có báo thức lịch Quando? chỉ reo một lần.';

  @override
  String get loudNotificationsShabbatNote => 'Im lặng trong ngày Sabát và lễ.';

  @override
  String get busyMode => 'Chế độ bận';

  @override
  String get busyModeSubtitle => 'Không làm phiền và tự động trả lời khi bạn bận';

  @override
  String get busyIntro =>
      'Khi bạn bận, Quando? có thể làm điện thoại im lặng và trả lời tin nhắn thay bạn. Báo thức vẫn reo.';

  @override
  String get busyIosFocus =>
      'Trên iPhone và iPad, ứng dụng không thể bật Tập trung hay trả lời tin nhắn. Trong ứng dụng Phím tắt, hãy tạo tự động hóa \"Khi mở Quando?\" hoặc theo giờ để bật Tập trung, rồi đặt Tập trung tự động trả lời.';

  @override
  String get busyWhileHeading => 'KHI BẠN BẬN';

  @override
  String get busyDnd => 'Không làm phiền';

  @override
  String get busyDndHint =>
      'Chỉ ưu tiên: cuộc gọi và tin nhắn im lặng, báo thức vẫn reo. Kết thúc thì trở lại bình thường.';

  @override
  String get busyDndNoAccess => 'Quando? chưa được phép đổi Không làm phiền.';

  @override
  String get busyReplies => 'Trả lời tin nhắn';

  @override
  String get busyRepliesHint =>
      'Mỗi người một lần, bằng nội dung của bạn, qua nút Trả lời của chính ứng dụng. Chỉ Android.';

  @override
  String get busyRepliesDisclosureTitle => 'Cho phép Quando? trả lời tin nhắn?';

  @override
  String get busyRepliesDisclosure =>
      'Để trả lời thay bạn, Quando? cần quyền truy cập thông báo. Chỉ khi bạn bận, ứng dụng xem thông báo tin nhắn từ các ứng dụng bạn chọn, đọc tên người gửi ngay trên điện thoại này và gửi nội dung của bạn một lần qua nút Trả lời của chính ứng dụng. Tin nhắn không bao giờ được lưu hay gửi đi nơi khác. Nhóm sẽ bị bỏ qua trừ khi bạn cho phép.';

  @override
  String get busyReplyText => 'Câu trả lời của bạn';

  @override
  String busyReplyTextHint(String until) {
    return '$until sẽ thành giờ kết thúc chế độ bận.';
  }

  @override
  String busyReplyDefault(String until) {
    return 'Mình đang bận, sẽ trả lời sau $until.';
  }

  @override
  String get busyGroups => 'Trả lời cả trong nhóm';

  @override
  String get busyGroupsHint => 'Tắt: không bao giờ trả lời nhóm.';

  @override
  String get busyRepliesOnShabbat => 'Trả lời cả trong Sabát và lễ';

  @override
  String get busyAskRabbi => 'Mặc định tắt. Hãy hỏi giáo sĩ của bạn trước khi bật cho ngày Sabát.';

  @override
  String get busyWhenHeading => 'KHI NÀO BẠN BẬN';

  @override
  String get busyWhenHint =>
      'Bật \"Bận trong các sự kiện này\" ở báo thức lịch, hoặc \"Bận sau khi reo\" ở báo thức.';

  @override
  String get busyDuringLock => 'Bận khi bật chế độ khóa';

  @override
  String get busyNoneComing => 'Không có lúc bận trong 7 ngày tới.';

  @override
  String get busyDuringEvents => 'Bận trong các sự kiện này';

  @override
  String get busyDuringEventsHint => 'Chế độ bận từ lúc bắt đầu đến khi kết thúc mỗi sự kiện.';

  @override
  String get busySettings => 'Cài đặt chế độ bận';

  @override
  String get busyAfterRing => 'Bận sau khi reo';

  @override
  String get busyAfterRingHint => 'Không làm phiền và tự động trả lời một lúc, như tập thể dục hay ngủ trưa.';

  @override
  String get shareCard => 'Chia sẻ buổi sáng';

  @override
  String get shareCardSubtitle => 'Bầu trời và câu nói hôm nay, hoặc ảnh của bạn, cho Tin và trạng thái';

  @override
  String get shareAppMissing => 'Điện thoại không có ứng dụng đó.';

  @override
  String get shareAsIs => 'Chia sẻ nguyên bản';

  @override
  String get shareTapQuote => 'Chạm vào câu nói để đổi câu khác.';

  @override
  String get shareStory => 'Tin';

  @override
  String get shareSquare => 'Vuông';

  @override
  String get shareYourWords => 'Lời của bạn (không bắt buộc)';

  @override
  String get shareYourWordsHint => 'Thay cho câu nói hôm nay';

  @override
  String get shareYourPhoto => 'Ảnh của bạn';

  @override
  String get shareOtherPhoto => 'Ảnh khác';

  @override
  String get shareSkyBack => 'Bầu trời hôm nay';

  @override
  String get shareYourVideo => 'Video của bạn';

  @override
  String get shareInstagramStory => 'Tin Instagram';

  @override
  String get shareWhatsApp => 'WhatsApp: trạng thái hoặc trò chuyện';

  @override
  String get shareMore => 'Ứng dụng khác';

  @override
  String get shareYouPost => 'Quando? mở ứng dụng với thẻ đã sẵn sàng. Bạn chọn nơi đăng và tự nhấn Đăng.';

  @override
  String get shareAndroidFirst => 'Sắp có chia sẻ trên iPhone và iPad.';

  @override
  String songSaved(String name) {
    return 'Đã lưu “$name” làm âm báo thức';
  }

  @override
  String get shareToQuando => 'Chia sẻ bài hát tới Quando?';

  @override
  String get shareToQuandoHint =>
      'Trong YouTube, YouTube Music, Spotify, SoundCloud hoặc Apple Music, nhấn Chia sẻ rồi Quando?. Bài hát thành âm báo thức phát trong chính ứng dụng đó.';

  @override
  String get askOption => 'Nói hoặc gõ';

  @override
  String get askOptionHint => '“Mai 6 giờ”, “30 phút trước bình minh”';

  @override
  String get askHint => 'vd: đánh thức tôi 30 phút trước bình minh vào ngày thường';

  @override
  String get askListening => 'Đang nghe…';

  @override
  String get askNotUnderstood => 'Không tìm thấy giờ. Thử “7 giờ sáng ngày thường” hoặc “sau 20 phút”.';

  @override
  String askAnswerFromCalendar(String name) {
    return 'Từ lịch “$name” của bạn';
  }

  @override
  String get askAnswerBuiltIn => 'Giờ của Quando? cho thành phố của bạn';

  @override
  String get askNoAnswer => 'Chưa tìm thấy giờ.';

  @override
  String get askNoSpeech => 'Thiết bị này không hỗ trợ giọng nói. Bạn có thể gõ.';

  @override
  String get askShabbatOff => 'Bật Shabbat trong Cài đặt để giờ Shabbat đổ chuông.';

  @override
  String askSaved(String what) {
    return 'Đã lưu: $what';
  }

  @override
  String get askMic => 'Nói';

  @override
  String get askMorning => 'Sáng';

  @override
  String get askEvening => 'Tối';

  @override
  String get askUnsure => 'Có thể tôi đã bỏ sót một phần. Hãy kiểm tra trước khi lưu.';

  @override
  String get askTeach => 'Dạy tôi điều này';

  @override
  String askTaught(String phrase, String time) {
    return 'Đã hiểu: “$phrase” giờ có nghĩa là $time.';
  }

  @override
  String get askSkipAction => 'Bỏ qua';

  @override
  String get askNoMatch => 'Không có báo thức nào khớp.';

  @override
  String askTurnedOff(String what) {
    return 'Đã tắt: $what';
  }

  @override
  String askSkipped(String what) {
    return 'Đã bỏ qua: $what';
  }

  @override
  String askEventPlan(String offset, String event) {
    return '$offset “$event” trong lịch của bạn';
  }

  @override
  String askEventNoCalendar(String event) {
    return 'Kết nối lịch để Quando? tìm được “$event”.';
  }

  @override
  String askSnoozeAll(int minutes) {
    return 'Báo lại: $minutes phút, cho báo thức này';
  }

  @override
  String askWakeWith(String sound) {
    return 'Đánh thức bạn bằng $sound';
  }

  @override
  String get askReadAs => 'Được hiểu là';

  @override
  String get askHelpTitle => 'Giúp cải thiện báo thức bằng giọng nói';

  @override
  String get askHelpBody =>
      'Gửi ẩn danh điều bạn nói hoặc gõ và việc bạn đã làm. Không có tài khoản hay ID thiết bị.';

  @override
  String get askHelpPromptTitle => 'Giúp Quando? hiểu bạn hơn?';

  @override
  String askHelpPromptBody(String sentence) {
    return 'Chúng tôi sẽ gửi điều bạn nói hoặc gõ, như “$sentence”, và việc bạn đã lưu hay chưa. Ẩn danh: không tên, tài khoản hay ID thiết bị. Bạn có thể tắt bất cứ lúc nào.';
  }

  @override
  String get askHelpYes => 'Có, giúp';

  @override
  String get askHelpNo => 'Không, cảm ơn';

  @override
  String get askQuoteTranslation =>
      'Cuộc đời không phải là những gì ta đã sống, mà là những gì ta nhớ và cách ta nhớ để kể lại.';

  @override
  String get askHelpQuote => '';

  @override
  String get quickSetups => 'Thiết lập nhanh';

  @override
  String get qsMorningTitle => 'Buổi sáng hiệu quả';

  @override
  String get qsStartTitle => 'Không bỏ lỡ giờ bắt đầu';

  @override
  String get qsStretchTitle => 'Làm việc theo từng đợt';

  @override
  String get qsWillChange => 'Điều sẽ thay đổi';

  @override
  String get qsAlreadyOn => 'Đã bật. Không có gì để đổi.';

  @override
  String get qsApply => 'Áp dụng';

  @override
  String get qsDone => 'Xong';

  @override
  String get qsUndo => 'Hoàn tác';

  @override
  String get qsSnoozeTimes => 'Số lần báo lại cho phép';

  @override
  String get qsSnoozeMinutes => 'Số phút báo lại';

  @override
  String get qsFiveLeft => 'Còn 5 phút';

  @override
  String get syncHeading => 'Khi lịch thay đổi';

  @override
  String get syncLive => 'Theo lịch';

  @override
  String get syncLiveHint =>
      'Sự kiện mới có báo thức. Sự kiện dời giờ thì báo thức dời theo. Sự kiện bị xoá thì mất báo thức.';

  @override
  String get syncKeepFirst => 'Giữ như lúc đầu thấy';

  @override
  String get syncKeepFirstHint =>
      'Sự kiện mới vẫn có báo thức. Đã đặt rồi thì báo thức giữ nguyên, kể cả khi sự kiện bị dời hay bị xoá.';

  @override
  String get syncSnapshot => 'Chỉ các sự kiện hiện có';

  @override
  String get syncSnapshotHint =>
      'Chỉ các sự kiện có trong lịch lúc bạn lưu, đúng như hiện tại. Sau đó không thêm gì mới.';

  @override
  String get syncHelpButton => 'Cách hoạt động';

  @override
  String get syncHelpTitle => 'Báo thức theo lịch của bạn như thế nào';

  @override
  String get syncHelpIntro =>
      'Quy tắc này tiếp tục tìm các sự kiện khớp với tìm kiếm của bạn. Bạn chọn điều gì xảy ra khi lịch thay đổi.';

  @override
  String get syncHelpExampleLive =>
      'Ví dụ: quy tắc cho “nha sĩ”. Nha sĩ dời lịch hẹn từ thứ Ba sang thứ Tư, báo thức của bạn cũng sang thứ Tư. Nếu lịch hẹn bị huỷ, báo thức biến mất.';

  @override
  String get syncHelpExampleKeepFirst =>
      'Cùng quy tắc: lịch hẹn dời sang thứ Tư, nhưng báo thức vẫn ở thứ Ba, như Quando? thấy lúc đầu. Lịch hẹn mới tháng sau vẫn có báo thức riêng.';

  @override
  String get syncHelpExampleSnapshot =>
      'Cùng quy tắc: bạn có báo thức cho các lịch hẹn có trong lịch hôm nay, và chúng giữ nguyên. Lịch hẹn thêm vào tháng sau không có báo thức.';

  @override
  String get syncHelpTip => 'Chưa chắc? Cứ để “Theo lịch”.';

  @override
  String get syncHelpWhenTitle => 'Khi nào Quando? nhận ra thay đổi?';

  @override
  String get syncHelpWhenOpen =>
      'Khi Quando? đang mở: trong vài giây. Google Lịch kết nối ở đây được kiểm tra mỗi 2 phút.';

  @override
  String get syncHelpWhenClosed =>
      'Khi Quando? đóng: lần tới bạn mở nó. Đến lúc đó, báo thức đã đặt vẫn reo vào giờ cũ.';

  @override
  String get syncHelpWhenClosedApple =>
      'iPhone và iPad không cho ứng dụng theo dõi lịch ở chế độ nền, nên thay đổi được nhận khi bạn mở Quando?.';

  @override
  String get tapMiddleToStop => 'Chạm vào giữa để tắt';

  @override
  String get uiSimple => 'Đơn giản';

  @override
  String get uiEverything => 'Tất cả';

  @override
  String get themeTitle => 'Giao diện';

  @override
  String get themeAuto => 'Tự động';

  @override
  String get themeDark => 'Tối';

  @override
  String get themeLight => 'Sáng';

  @override
  String get firstRunTitle => 'Bạn muốn thấy bao nhiêu?';

  @override
  String get firstRunSimpleHint => 'Báo thức và những điều cơ bản';

  @override
  String get firstRunEverythingHint => 'Lịch, Shabbat, hẹn giờ, thời tiết và hơn thế';

  @override
  String get firstRunEverythingHintPlain => 'Lịch, hẹn giờ, thời tiết và hơn thế';

  @override
  String get firstRunLoseTrack => 'Tôi hay quên mất thời gian';

  @override
  String missedAsk(String time) {
    return 'Báo thức $time có reo không?';
  }

  @override
  String get missedYes => 'Có';

  @override
  String get missedNo => 'Không';

  @override
  String get againUntilDone => 'Lặp lại đến khi xong';

  @override
  String get firstRunChangeLater => 'Bạn có thể đổi bất cứ lúc nào trong Cài đặt.';

  @override
  String get continueLabel => 'Tiếp tục';

  @override
  String get everyAlarm => 'Mọi báo thức';

  @override
  String get wakeMeWith => 'Đánh thức tôi bằng';

  @override
  String get ringOrMusic => 'Chuông hoặc nhạc';

  @override
  String get ringsForRow => 'Đổ chuông trong';

  @override
  String gentleBeforeValue(int minutes) {
    return 'Trước $minutes phút';
  }

  @override
  String get quandoSounds => 'Âm thanh của Quando?';

  @override
  String get aSongApps => 'Một bài hát (Spotify, YouTube…)';

  @override
  String get myRecording => 'Bản ghi của tôi';

  @override
  String get useForNewAlarms => 'Dùng cho báo thức mới';

  @override
  String get iWillLabel => 'Khi chuông reo, tôi sẽ…';

  @override
  String get foldVolume => 'Âm lượng và mờ dần';

  @override
  String get foldSnoozeStop => 'Báo lại và tắt';

  @override
  String get foldExtras => 'Lịch và tiện ích thêm';

  @override
  String get groupAlarms => 'Báo thức';

  @override
  String get groupCalendarShabbat => 'Lịch và Shabbat';

  @override
  String get groupLookQuotes => 'Giao diện và trích dẫn';

  @override
  String get groupConnectionsSync => 'Kết nối và đồng bộ';

  @override
  String qsSummary(int count, int on) {
    return '$count thiết lập · $on đang bật';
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
  String get weatherRemindersTitle => 'Nhắc nhở thời tiết';

  @override
  String get weatherRemindersSubtitle => 'Đổ chuông trước khi mưa, giông hoặc tuyết';

  @override
  String get weatherIntro =>
      'Nhận nhắc nhở trước khi mưa, giông hoặc tuyết, bao nhiêu tùy bạn. Quando? đọc dự báo và đặt chúng trên điện thoại của bạn.';

  @override
  String get weatherBackgroundNote => 'Ứng dụng cũng kiểm tra dự báo ở chế độ nền vài giờ một lần.';

  @override
  String get weatherOpenNote => 'Ứng dụng đọc dự báo khi bạn mở nó và không thể kiểm tra khi đang đóng.';

  @override
  String get weatherNoPlace => 'Hãy chọn vị trí của bạn trên màn hình chính trước, để có dự báo mà đọc.';

  @override
  String get weatherWhichHeading => 'Thời tiết nào';

  @override
  String get weatherWhenHeading => 'Khi nào';

  @override
  String get weatherAnytime => 'Bất cứ lúc nào trong ngày';

  @override
  String get weatherAnytimeHint => 'Trước khi thời tiết đến, dù bạn đang làm gì.';

  @override
  String get weatherTied => 'Trước báo thức và sự kiện lịch của tôi';

  @override
  String get weatherTiedHint =>
      'Khi dự báo có thời tiết đó quanh một báo thức hoặc sự kiện, hãy nhắc tôi trước, ví dụ trước khi đi làm.';

  @override
  String get weatherRemindersHeading => 'Nhắc nhở';

  @override
  String weatherLeadMinutes(int n) {
    return 'Trước $n phút';
  }

  @override
  String weatherLeadHours(int n) {
    return 'Trước $n giờ';
  }

  @override
  String get weatherAlarmOption => 'Báo thức';

  @override
  String get weatherSoftOption => 'Nhẹ nhàng';

  @override
  String get weatherRemove => 'Xóa';

  @override
  String get weatherAddReminder => 'Thêm nhắc nhở';

  @override
  String get weatherQuietHeading => 'Giờ yên tĩnh';

  @override
  String get weatherQuietSwitch => 'Giờ yên tĩnh';

  @override
  String get weatherQuietHint =>
      'Không nhắc nhở nào đổ chuông trong khoảng này. Cái rơi vào đó sẽ chờ đến khi hết, nếu lúc đó thời tiết chưa đến.';

  @override
  String get weatherQuietFrom => 'Từ';

  @override
  String get weatherQuietTo => 'Đến';

  @override
  String get weatherComingUp => 'Sắp tới';

  @override
  String get weatherNothingComing => 'Dự báo hai ngày tới không có gì.';

  @override
  String weatherRingsAt(String when) {
    return 'Đổ chuông $when';
  }

  @override
  String get weatherShabbatNote => 'Nhắc nhở thời tiết im lặng trong ngày Shabbat và lễ.';

  @override
  String get weatherTitleRain => 'Dự báo mưa';

  @override
  String get weatherTitleThunder => 'Dự báo giông bão';

  @override
  String get weatherTitleSnow => 'Dự báo tuyết';

  @override
  String get weatherTitleFog => 'Dự báo sương mù';

  @override
  String weatherBodyAny(String time) {
    return 'Khoảng $time';
  }

  @override
  String weatherBodyTied(String event, String time) {
    return '$event · khoảng $time';
  }

  @override
  String get alarmPriority => 'Mức ưu tiên';

  @override
  String get alarmPriorityQuiet => 'Yên lặng';

  @override
  String get alarmPriorityQuietHint => 'Thông báo im lặng';

  @override
  String get alarmPriorityNormal => 'Bình thường';

  @override
  String get alarmPriorityNormalHint => 'Thông báo có âm thanh';

  @override
  String get alarmPriorityLoud => 'To';

  @override
  String get alarmPriorityLoudHint => 'Báo thức toàn màn hình, kể cả khi Không làm phiền';

  @override
  String get alarmPriorityEverywhere => 'Mọi nơi';

  @override
  String get alarmPriorityEverywhereHint => 'Điện thoại và Bluetooth cùng lúc';

  @override
  String get alarmPriorityCritical => 'Khẩn cấp';

  @override
  String get alarmPriorityCriticalHint => 'Reo đến khi bạn tắt';

  @override
  String get testShabbatReminders => 'Thử nhắc nhở Shabbat';

  @override
  String get testShabbatSet =>
      'Đã đặt nhắc nhở thử. Cái đầu tiên reo sau 1 phút; bạn có thể khóa điện thoại.';

  @override
  String get testShabbatNone => 'Chưa có nhắc nhở Shabbat nào được lên kế hoạch.';
}
