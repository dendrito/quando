// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for German (`de`).
class AppLocalizationsDe extends AppLocalizations {
  AppLocalizationsDe([String locale = 'de']) : super(locale);

  @override
  String get restoreShabbatAlarms => 'Schabbat-Wecker zurücksetzen';

  @override
  String get chanukahLights => 'Chanukka-Lichter';

  @override
  String get purim => 'Purim';

  @override
  String get fastBegins => 'Fasten beginnt';

  @override
  String get fastEnds => 'Fasten endet';

  @override
  String get fastDays => 'Fastentage';

  @override
  String get fastGedaliah => 'Fasten Gedalja';

  @override
  String get fastTevet => '10. Tewet';

  @override
  String get fastEsther => 'Ester-Fasten';

  @override
  String get fastTammuz => '17. Tamus';

  @override
  String get tishaBav => 'Tischa beAw';

  @override
  String get festivalAlarms => 'Feiertage';

  @override
  String get undo => 'Rückgängig';

  @override
  String duplicatedNamed(String name) {
    return '„$name“ dupliziert';
  }

  @override
  String deletedNamed(String name) {
    return '„$name“ gelöscht';
  }

  @override
  String get when => 'Wann?';

  @override
  String get newAtTime => 'Zu einer Uhrzeit';

  @override
  String get newAtTimeHint => 'Jeden Werktag um 7:00, einmal um 15:30…';

  @override
  String get newAroundEvent => 'Rund um ein Ereignis';

  @override
  String get newAroundEventHint =>
      'Kalender, Schabbat- und Sonnenzeiten durchsuchen, dann vorher, pünktlich oder danach klingeln';

  @override
  String get editThisAlarm => 'Diesen Wecker bearbeiten';

  @override
  String editNamed(String name) {
    return '„$name“ bearbeiten';
  }

  @override
  String get preset => 'Vorlage';

  @override
  String get editThisCalendarRule => 'Diese Kalenderregel bearbeiten';

  @override
  String get ringThisOneAfterAll => 'Doch klingeln lassen';

  @override
  String get skipJustThisOne => 'Nur diesen überspringen';

  @override
  String get renameGroup => 'Gruppe umbenennen';

  @override
  String quickSet(String label, String time) {
    return '$label · klingelt um $time';
  }

  @override
  String get newAlarm => 'Neuer Wecker';

  @override
  String get appName => 'Quando?';

  @override
  String get lockMode => 'Sperrmodus';

  @override
  String get calendars => 'Kalender';

  @override
  String get settings => 'Einstellungen';

  @override
  String get nextAlarmHeading => 'NÄCHSTER WECKER';

  @override
  String get nothingSet => 'Nichts gestellt';

  @override
  String get tagline => 'Alles zu seiner Zeit.';

  @override
  String sunriseAt(String time) {
    return 'Sonnenaufgang $time';
  }

  @override
  String sunsetAt(String time) {
    return 'Sonnenuntergang $time';
  }

  @override
  String get alarmsMayNotRing => 'Deine Wecker klingeln vielleicht nicht';

  @override
  String get tapToFixIt => 'Zum Beheben tippen';

  @override
  String inMinutes(int minutes) {
    return 'In $minutes Min.';
  }

  @override
  String get atSunset => 'Bei Sonnenuntergang';

  @override
  String get sunset => 'Sonnenuntergang';

  @override
  String get shabbatModeIsOn => 'SCHABBATMODUS AN';

  @override
  String nextInCity(String city) {
    return 'NÄCHSTER · $city';
  }

  @override
  String get candleLighting => 'Kerzenzünden';

  @override
  String get havdalah => 'Hawdala';

  @override
  String get shabbatAndFestivals => 'Schabbat & Feiertage';

  @override
  String get yourAlarmsHeading => 'DEINE WECKER';

  @override
  String get tapWhenToAdd => 'Tippe auf Wann?, um einen Wecker hinzuzufügen.';

  @override
  String get aroundEventsHeading => 'RUND UM EREIGNISSE';

  @override
  String searchFor(String words) {
    return 'Suche: $words';
  }

  @override
  String get thisWeekHeading => 'WECKER DIESE WOCHE';

  @override
  String get noAlarmsThisWeek => 'Keine Wecker in den nächsten 7 Tagen.';

  @override
  String get alarmsSetThemselves =>
      'Die Wecker stellen sich auf diesem Handy selbst, sobald du etwas änderst.';

  @override
  String cityTime(String city) {
    return '$city-Zeit';
  }

  @override
  String get more => 'Mehr';

  @override
  String get turnOff => 'Ausschalten';

  @override
  String get turnOn => 'Einschalten';

  @override
  String get duplicate => 'Duplizieren';

  @override
  String get delete => 'Löschen';

  @override
  String get inOneHour => 'In 1 Stunde';

  @override
  String get logoLabel => 'Quando?-Logo';

  @override
  String get noTimesSet => 'Keine Zeiten';

  @override
  String get atTheMoment => 'zum Zeitpunkt';

  @override
  String timesRange(int count, String from, String to) {
    return '$count-mal · $from bis $to';
  }

  @override
  String spanDays(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: '$n Tage', one: '1 Tag');
    return '$_temp0';
  }

  @override
  String spanHours(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: '$n Stunden', one: '1 Stunde');
    return '$_temp0';
  }

  @override
  String spanMinutes(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: '$n Minuten', one: '1 Minute');
    return '$_temp0';
  }

  @override
  String spanSeconds(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: '$n Sekunden', one: '1 Sekunde');
    return '$_temp0';
  }

  @override
  String get now => 'jetzt';

  @override
  String spanBefore(String span) {
    return '$span vorher';
  }

  @override
  String spanAfter(String span) {
    return '$span danach';
  }

  @override
  String alarmCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: '$n Wecker', one: '1 Wecker');
    return '$_temp0';
  }

  @override
  String get allOn => 'alle an';

  @override
  String get allOff => 'alle aus';

  @override
  String someOn(int n) {
    return '$n an';
  }

  @override
  String skippedBody(String body) {
    return 'Übersprungen · $body';
  }

  @override
  String timeToTime(String from, String to) {
    return '$from bis $to';
  }

  @override
  String skippedCount(int n) {
    return '$n übersprungen';
  }

  @override
  String get sunNoRiseSet => 'Die Sonne geht hier heute weder auf noch unter';

  @override
  String sunProgress(int percent) {
    return 'Die Sonne hat $percent % des Tages hinter sich';
  }

  @override
  String get sunIsDown => 'Die Sonne ist untergegangen';

  @override
  String get searchCity => 'Stadt suchen';

  @override
  String get tomorrowLower => 'morgen';

  @override
  String get yesterdayLower => 'gestern';

  @override
  String get worldClocksHeading => 'WELTUHREN';

  @override
  String get add => 'Hinzufügen';

  @override
  String cityHere(String city) {
    return '$city · hier';
  }

  @override
  String get worldClocksHint =>
      'Füge Städte hinzu, um hier ihre Uhrzeit zu sehen. Nach links wischen zum Entfernen.';

  @override
  String get groupNameHint => 'Arbeit, Kinder, Sport…';

  @override
  String get cancel => 'Abbrechen';

  @override
  String get ok => 'OK';

  @override
  String get noGroup => 'Keine Gruppe';

  @override
  String get newGroupEllipsis => 'Neue Gruppe…';

  @override
  String get newGroup => 'Neue Gruppe';

  @override
  String secondsShort(int n) {
    return '$n s';
  }

  @override
  String minutesShort(int n) {
    return '$n Min.';
  }

  @override
  String get minutes => 'Minuten';

  @override
  String get ringFor => 'Klingeln für';

  @override
  String get seconds => 'Sekunden';

  @override
  String get oneSecondLess => '1 Sekunde weniger';

  @override
  String get oneSecondMore => '1 Sekunde mehr';

  @override
  String inDays(int d) {
    return 'in $d T';
  }

  @override
  String inDaysHours(int d, int h) {
    return 'in $d T $h Std';
  }

  @override
  String inHours(int h) {
    return 'in $h Std';
  }

  @override
  String inHoursMinutes(int h, int m) {
    return 'in $h Std $m Min';
  }

  @override
  String inMins(int m) {
    return 'in $m Min';
  }

  @override
  String placeChange(String city, String where) {
    return '$city · $where · ändern';
  }

  @override
  String get israel => 'Israel';

  @override
  String get outsideIsrael => 'außerhalb Israels';

  @override
  String get comingUpHeading => 'DEMNÄCHST';

  @override
  String get lockForShabbat => 'Handy am Schabbat sperren';

  @override
  String get lockForShabbatHint => 'Vom Kerzenzünden bis zur Hawdala, auch an Feiertagen';

  @override
  String get ownShabbatAlarmsHeading => 'DEINE SCHABBAT-WECKER';

  @override
  String get addShabbatAlarm => 'Schabbat- oder Feiertagswecker hinzufügen';

  @override
  String get readyMadeHeading => 'FERTIGE WECKER';

  @override
  String bringBackDeleted(int n) {
    return 'Gelöschte zurückholen ($n)';
  }

  @override
  String get presetsHint => 'Tippe auf einen, um seine Zeiten zu ändern. Wegwischen zum Löschen.';

  @override
  String get lockSentence =>
      'Beschränke das Handy auf Uhr und Wecker, für Schabbat oder eine konzentrierte Nacht.';

  @override
  String get lockExplain =>
      'Im gesperrten Zustand zeigt Quando? nur die Uhrzeit, den nächsten Wecker und das Ende der Sperre. Wecker funktionieren weiter, und bis zur Entsperrung lässt sich nichts ändern.';

  @override
  String get lockNowHeading => 'JETZT SPERREN';

  @override
  String get lockAutoHeading => 'AUTOMATISCH SPERREN';

  @override
  String get shabbatAndFestivalsLong => 'Schabbat und Feiertage';

  @override
  String get fromCandleToHavdalah => 'Vom Kerzenzünden bis zur Hawdala';

  @override
  String get lockCalendarWord => 'Bei Kalenderereignissen mit diesem Wort';

  @override
  String get lockCalendarWordHint => 'z. B. sperren, Prüfung, Fokus';

  @override
  String get leaveEmptyForNone => 'Leer lassen für keine';

  @override
  String get connectCalendarsFirst => 'Erst Kalender verbinden (Kalendersymbol)';

  @override
  String get openWhenLockStarts => 'Quando? öffnen, wenn eine Sperre beginnt';

  @override
  String get openWhenLockStartsHint =>
      'Ein sanfter 1-Sekunden-Ton holt Quando? nach vorn, damit es sperren kann';

  @override
  String get pinToScreen => 'Quando? am Bildschirm anheften';

  @override
  String get pinToScreenHint =>
      'Andere Apps lassen sich während der Sperre nicht öffnen. Android fragt beim ersten Mal nach.';

  @override
  String get noLocksComingUp => 'Keine Sperren geplant.';

  @override
  String get leaveLockEarly => 'Um früher zu entsperren, halte „Zum Entsperren halten“ 3 Sekunden gedrückt.';

  @override
  String get locked => 'Gesperrt';

  @override
  String get shabbatShalom => 'Schabbat Schalom';

  @override
  String get chagSameach => 'Chag Sameach';

  @override
  String get unlocksHeading => 'ENTSPERRT';

  @override
  String get nowCap => 'Jetzt';

  @override
  String get nextAlarm => 'Nächster Wecker';

  @override
  String get holdToUnlock => 'Zum Entsperren halten';

  @override
  String get lockSentenceCalm =>
      'Sperre das Telefon auf Uhr und Wecker: für eine Prüfung, ein Meeting oder einen ruhigen Abend.';

  @override
  String get lockCalendarHeading => 'MIT DEINEM KALENDER';

  @override
  String get lockCalendarExplain =>
      'Sperre während eines Termins oder von einem Termin bis zum nächsten, den du nennst. Klappt mit jedem gewählten Kalender, auch geteilten.';

  @override
  String get lockAddCalendar => 'Kalendersperre hinzufügen';

  @override
  String get lockEditCalendar => 'Kalendersperre';

  @override
  String get lockDuring => 'Während eines Termins';

  @override
  String get lockBetween => 'Zwischen zwei Terminen';

  @override
  String get lockStartsAt => 'Termine namens…';

  @override
  String get lockStartsAtBetween => 'Beginnt bei einem Termin namens…';

  @override
  String get lockEndsAt => 'Endet beim nächsten Termin namens…';

  @override
  String get lockStartHint => 'z. B. Prüfung, Fokus, Sport';

  @override
  String get lockEndHint => 'z. B. zu Hause';

  @override
  String get lockAnyCalendar => 'Jeder Kalender';

  @override
  String get lockNoMatches => 'Noch passt nichts in deinen Kalendern.';

  @override
  String get lockNextTimes => 'NÄCHSTE MALE';

  @override
  String lockDuringTitle(String a) {
    return 'Während „$a“';
  }

  @override
  String lockBetweenTitle(String a, String b) {
    return 'Von „$a“ bis zum nächsten „$b“';
  }

  @override
  String lockShabbatCalendarFound(String name) {
    return '„$name“ enthält Schabbat-Zeiten.';
  }

  @override
  String get lockShabbatFromCalendar => 'Vom Kerzenzünden bis Hawdala sperren';

  @override
  String get lockShabbatFromCalendarHint =>
      'Nutzt die Zeiten aus diesem Kalender, mit Kerzen auf dem Sperrbildschirm.';

  @override
  String get lockMoreWays => 'Weitere Sperren';

  @override
  String get lockQuietTime => 'Ruhezeit';

  @override
  String nextCandleLightingFrom(String time, String name) {
    return 'Nächstes Kerzenzünden: $time, aus $name';
  }

  @override
  String get calendarAlarm => 'Kalenderwecker';

  @override
  String get connectCalendars => 'Kalender verbinden';

  @override
  String get calendarAlarmsHeading => 'KALENDERWECKER';

  @override
  String get calendarNoneYet => 'Noch keine. Starte mit diesem und passe ihn an:';

  @override
  String get fifteenBeforeEvery => '15 Minuten vor jedem Termin';

  @override
  String get useTheseCalendarsHeading => 'DIESE KALENDER VERWENDEN';

  @override
  String get noTimedEvents => 'Keine anstehenden Termine mit Uhrzeit in diesen Kalendern.';

  @override
  String get atTheStart => 'zu Beginn';

  @override
  String everyForBefore(String every, String span) {
    return 'alle $every für $span vorher';
  }

  @override
  String spanAfterItEnds(String span) {
    return '$span nach dem Ende';
  }

  @override
  String get noAlarmsChosen => 'Keine Wecker gewählt';

  @override
  String get gentleWakeUp => 'Sanftes Wecken';

  @override
  String gentleSummary(int minutes, String sound) {
    return '$minutes Min. vorher · $sound';
  }

  @override
  String get off => 'Aus';

  @override
  String get gentleSentence =>
      'Ein ruhiger Klang beginnt leise vor deinem Wecker, damit du nie aufschreckst.';

  @override
  String get gentleExplain =>
      'Er wird langsam lauter, holt dich aus dem leichten Schlaf und hört kurz vor dem Wecker auf.';

  @override
  String get startsBeforeHeading => 'BEGINNT VOR DEM WECKER';

  @override
  String get leadUpSoundHeading => 'VORKLANG';

  @override
  String get listen => 'Anhören';

  @override
  String get whoRecordedThese => 'Wer diese aufgenommen hat';

  @override
  String get done => 'Fertig';

  @override
  String get soundCredits => 'Klangnachweise';

  @override
  String yourTimeCity(String city) {
    return 'Deine Zeit ($city)';
  }

  @override
  String get anotherCity => 'Andere Stadt…';

  @override
  String get ringingIn5 => 'Klingelt in 5 Sekunden…';

  @override
  String get alarmSaved => 'Wecker gespeichert.';

  @override
  String alarmSetFor(String span) {
    return 'Wecker in $span gestellt.';
  }

  @override
  String hoursMinutesShort(int h, int m) {
    return '$h Std. $m Min.';
  }

  @override
  String get editAlarm => 'Wecker bearbeiten';

  @override
  String get previewCaps => 'VORSCHAU';

  @override
  String get saveCaps => 'SPEICHERN';

  @override
  String cityTimeForYou(String city, String time) {
    return '$city-Zeit · $time bei dir';
  }

  @override
  String repeatHeading(String repeat) {
    return 'WIEDERHOLEN · $repeat';
  }

  @override
  String get labelField => 'Bezeichnung (wird vorgelesen, wenn Sprachansage an ist)';

  @override
  String get group => 'Gruppe';

  @override
  String ringsForHeading(String span) {
    return 'KLINGELT $span';
  }

  @override
  String useDefault(String value) {
    return 'Standard verwenden ($value)';
  }

  @override
  String get save => 'Speichern';

  @override
  String get sameTime => 'gleiche Zeit';

  @override
  String get untilYouStopIt => 'Bis du ihn stoppst';

  @override
  String get alarm => 'Wecker';

  @override
  String get once => 'Einmal';

  @override
  String get everyDay => 'Täglich';

  @override
  String get weekdays => 'Werktags';

  @override
  String get weekends => 'Am Wochenende';

  @override
  String timeInCity(String time, String city) {
    return '$time $city-Zeit';
  }

  @override
  String eventsMatching(String words) {
    return 'Termine mit „$words“';
  }

  @override
  String get everyEvent => 'Jeder Termin';

  @override
  String get sunrise => 'Sonnenaufgang';

  @override
  String havdalahEndOf(String day) {
    return 'Hawdala · Ende von $day';
  }

  @override
  String get yomTov => 'Jom Tow';

  @override
  String get shabbat => 'Schabbat';

  @override
  String get presetCountdown => 'Countdown bis zum Kerzenzünden';

  @override
  String get presetHourly => 'Stündlich, ab 6 Stunden vorher';

  @override
  String get presetDailyWeek => 'Einmal täglich, in der Woche davor';

  @override
  String get presetSecondNight => 'Kerzen am zweiten Abend';

  @override
  String get presetFridayReminder => 'Erinnerung 3 Stunden vorher: Handy laden';

  @override
  String get presetFridayReminderLabel => 'Lade dein Handy und stelle die Wecker für morgen';

  @override
  String get presetSunset => 'Sonnenuntergang, und 15 Minuten vorher';

  @override
  String get pesach => 'Pessach';

  @override
  String get shavuot => 'Schawuot';

  @override
  String get roshHashanah => 'Rosch Haschana';

  @override
  String get yomKippur => 'Jom Kippur';

  @override
  String get sukkot => 'Sukkot';

  @override
  String get sheminiAtzeret => 'Schemini Azeret';

  @override
  String get simchatTorah => 'Simchat Tora';

  @override
  String get readyNotifications => 'Wecker anzeigen';

  @override
  String get readyNotificationsWhy => 'Damit Weckbildschirm und Stopp-Taste erscheinen.';

  @override
  String get readyFullScreen => 'Über dem Sperrbildschirm klingeln';

  @override
  String get readyFullScreenWhy => 'Zeigt den Wecker im Vollbild, auch bei gesperrtem Handy.';

  @override
  String get readyExact => 'Auf die Minute klingeln';

  @override
  String get readyExactWhy => 'Ohne dies klingeln Wecker eventuell ein paar Minuten zu spät.';

  @override
  String get readyBattery => 'Im Energiesparmodus weiterlaufen';

  @override
  String get readyBatteryWhy => 'Verhindert, dass das Energiesparen Wecker nachts stummschaltet.';

  @override
  String get tipXiaomi =>
      'Xiaomi-Handys: unter Einstellungen › Apps › Quando? Autostart einschalten und Akkusparmodus auf Keine Einschränkungen setzen.';

  @override
  String get tipSamsung =>
      'Samsung-Handys: unter Einstellungen › Akku › Einschränkungen der Hintergrundnutzung prüfen, dass Quando? nicht schläft.';

  @override
  String get tipHuawei =>
      'Huawei- und Honor-Handys: unter Einstellungen › Akku › App-Start Quando? auf Manuell verwalten setzen und alles erlauben.';

  @override
  String get tipOther =>
      'Auf diesem Handy: unter Einstellungen › Akku Quando? im Hintergrund erlauben und die Optimierung dafür ausschalten.';

  @override
  String get testRing => 'Testklingeln';

  @override
  String get testRingBody => 'Quando? kann dich wecken';

  @override
  String get ringsIn20 => 'Klingelt in 20 Sekunden. Sperre jetzt dein Handy und warte.';

  @override
  String get readyToRing => 'Bereit zum Klingeln';

  @override
  String get checkingPhone => 'Handy wird geprüft…';

  @override
  String get phoneReady => 'Dein Handy ist bereit, jeden Wecker pünktlich klingeln zu lassen.';

  @override
  String thingsNeedFixing(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n Punkte müssen behoben werden, sonst klingeln Wecker vielleicht nicht.',
      one: '1 Punkt muss behoben werden, sonst klingeln Wecker vielleicht nicht.',
    );
    return '$_temp0';
  }

  @override
  String get fix => 'Beheben';

  @override
  String get testIn20 => 'Testen: in 20 Sekunden klingeln';

  @override
  String get testIn20Hint =>
      'Sperre das Handy und leg es weg. Klingelt der Wecker im Vollbild, ist alles bereit.';

  @override
  String get readyToRingHint => 'Prüfen, ob dein Handy jeden Wecker pünktlich klingeln lässt';

  @override
  String get connections => 'Verbindungen';

  @override
  String get timeZoneHeading => 'ZEITZONE';

  @override
  String get followPhone => 'Dem Handy folgen';

  @override
  String followPhoneNow(String city) {
    return 'Jetzt $city. Ändert sich auf Reisen von selbst.';
  }

  @override
  String get zoneFixed => 'Fest. Wecker behalten diese Zeit auch auf Reisen.';

  @override
  String get shabbatCityHeading => 'SCHABBAT-STADT';

  @override
  String get inIsraelOneDay => 'In Israel (ein Feiertag)';

  @override
  String candleMinutesHeading(int n) {
    return 'KERZENZÜNDEN: $n MINUTEN VOR SONNENUNTERGANG';
  }

  @override
  String get endOfShabbatHeading => 'ENDE VON SCHABBAT UND FEIERTAGEN';

  @override
  String get nightfallGeonim => 'Nachteinbruch (Geonim, 8,5°)';

  @override
  String get sephardiLondon => 'S&P London';

  @override
  String get rabbeinuTam => '72 Minuten nach Sonnenuntergang (Rabbenu Tam)';

  @override
  String get whenAlarmRingsHeading => 'WENN EIN WECKER KLINGELT';

  @override
  String get recordOrAddSounds => 'Klänge aufnehmen oder hinzufügen';

  @override
  String get ringsForThisLong => 'Klingelt so lange und hört dann von selbst auf';

  @override
  String get sameFades => 'Gleiche Überblendungen für alle Wecker';

  @override
  String get sameFadesOn => 'Ersetzt die Überblendungen jedes Weckers. Jeder behält seine Lautstärke.';

  @override
  String get sameFadesOff => 'Aus: Jeder Wecker nutzt die Überblendungen unter seiner Lautstärke.';

  @override
  String get sayItOutLoud => 'Laut ansagen';

  @override
  String get sayItOutLoudHint => 'Liest vor, wofür der Wecker ist, z. B. „Kerzenzünden, 15 Minuten vorher“';

  @override
  String get noSnooze => 'Keine Schlummerfunktion';

  @override
  String snoozeUpTo(int times, int minutes) {
    return 'Schlummern bis zu $times× à $minutes Min.';
  }

  @override
  String get wakeUpCheck => 'Wachkontrolle';

  @override
  String get wakeUpCheckHint =>
      'Klingelt nach dem Stoppen in 3 Minuten erneut, wenn du nicht „Bin wach“ tippst';

  @override
  String get solveSum => 'Rechenaufgabe zum Stoppen';

  @override
  String get provesAwake => 'Beweist, dass du wach bist';

  @override
  String get shabbatNoTasks =>
      'Am Schabbat und an Feiertagen gilt nichts davon: Wecker hören von selbst auf und verlangen nie, das Handy zu berühren.';

  @override
  String get testAlarmIn1 => 'Testwecker in 1 Minute';

  @override
  String get timesDisclaimer =>
      'Die Zeiten werden auf deinem Handy berechnet. Im Grenzfall frag deinen Rabbiner oder schau in den Gemeindekalender.';

  @override
  String get recommended => 'Empfohlen';

  @override
  String get chooseCity => 'Stadt wählen';

  @override
  String get testOnlyOnPhone => 'Testwecker funktionieren nur auf einem Handy.';

  @override
  String get testAlarm => 'Testwecker';

  @override
  String get testAlarmBody => 'So klingen deine Wecker';

  @override
  String get testAlarmIn1Set => 'Testwecker in 1 Minute. Du kannst das Handy sperren.';

  @override
  String get presetGone => 'Diese Vorlage gibt es nicht mehr.';

  @override
  String get editPreset => 'Vorlage bearbeiten';

  @override
  String get on => 'An';

  @override
  String get ringsHeading => 'KLINGELT';

  @override
  String get noTimesYet => 'Noch keine Zeiten. Unten hinzufügen.';

  @override
  String get atTheMomentItself => 'Genau zum Zeitpunkt';

  @override
  String get remove => 'Entfernen';

  @override
  String get addATime => 'Zeit hinzufügen';

  @override
  String get resetPreset => 'Auf Original zurücksetzen';

  @override
  String get skipOneHint =>
      'Um nur einen Wecker zu überspringen, tippe ihn unter „Wecker diese Woche“ auf dem Startbildschirm an.';

  @override
  String get unitMinutes => 'Minuten';

  @override
  String get unitHours => 'Stunden';

  @override
  String get unitDays => 'Tage';

  @override
  String get before => 'Vorher';

  @override
  String get after => 'Danach';

  @override
  String get oneWeek => '1 Woche';

  @override
  String daysShort(int n) {
    return '$n T';
  }

  @override
  String hoursShort(int n) {
    return '$n Std';
  }

  @override
  String get howToSearch => 'So suchst du';

  @override
  String get searchHelpWord => 'Der Titel enthält „dentist“, egal ob groß oder klein';

  @override
  String get searchHelpStar => '* steht für beliebige Buchstaben: dentist, dentures';

  @override
  String get searchHelpQuestion => '? steht für einen Buchstaben: yoga, toga';

  @override
  String get searchHelpPhrase => 'Genau diese Wortfolge';

  @override
  String get searchHelpAnd => 'Beide Wörter (AND)';

  @override
  String get searchHelpOr => 'Eins von beiden. | geht auch';

  @override
  String get searchHelpNot => 'Ausschließen. NOT und ! gehen auch';

  @override
  String get searchHelpBrackets => 'Klammern gruppieren Wörter';

  @override
  String get searchHelpEmpty => 'Leer lassen, um bei jedem Termin zu klingeln.';

  @override
  String get customTime => 'Eigene Zeit';

  @override
  String get other => 'Andere';

  @override
  String get sun => 'Sonne';

  @override
  String get calendar => 'Kalender';

  @override
  String get newEventAlarm => 'Neuer Terminwecker';

  @override
  String get eventAlarm => 'Terminwecker';

  @override
  String get findEventsHeading => 'TERMINE FINDEN';

  @override
  String get searchEventsHint => 'Suche: Zahnarzt, Sport OR Yoga, Zahn*…';

  @override
  String get alsoBuiltInTimes => 'Auch Schabbat-, Feiertags- und Sonnenzeiten';

  @override
  String get alsoBuiltInTimesHint => 'z. B. „kerzen*“, „hawdala“, „sonnenuntergang“';

  @override
  String get allMyCalendars => 'Alle meine Kalender';

  @override
  String get connectToSearch => 'Verbinde deine Kalender, um sie zu durchsuchen';

  @override
  String get searching => 'Suche…';

  @override
  String get nothingMatches60 => 'Keine Treffer in den nächsten 60 Tagen';

  @override
  String eventsIn60(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n Termine in den nächsten 60 Tagen',
      one: '1 Termin in den nächsten 60 Tagen',
    );
    return '$_temp0';
  }

  @override
  String nextRingsAt(String times, String title) {
    return 'Nächster: klingelt um $times für „$title“';
  }

  @override
  String showMoreLeft(int n) {
    return 'Mehr zeigen (noch $n)';
  }

  @override
  String get ringBeforeStartsHeading => 'VOR BEGINN KLINGELN';

  @override
  String get ringWhenStarts => 'Bei Beginn klingeln';

  @override
  String get repeatBeforeHeading => 'UND DAVOR WIEDERHOLEN';

  @override
  String get everyPrefix => 'Alle ';

  @override
  String get offLower => 'aus';

  @override
  String get forInfix => '  für ';

  @override
  String get ringAfterEndsHeading => 'NACH DEM ENDE KLINGELN';

  @override
  String get nameOptional => 'Name (optional)';

  @override
  String get toppedUp =>
      'Wecker werden für die nächsten 7 Tage gestellt und bei jedem Öffnen von Quando? ergänzt.';

  @override
  String get back => 'Zurück';

  @override
  String get next => 'Weiter';

  @override
  String get stepWhichEvents => 'Welche Termine';

  @override
  String get stepWhenToRing => 'Wann klingeln';

  @override
  String get stepHowItRings => 'Wie es klingelt';

  @override
  String defaultNamed(String name) {
    return 'Standard ($name)';
  }

  @override
  String get phoneAlarmSound => 'Weckton des Handys';

  @override
  String get onlineRadio => 'Online-Radio';

  @override
  String songLinkOpens(String app) {
    return 'Song-Link · öffnet $app';
  }

  @override
  String get builtIn => 'Eingebaut';

  @override
  String get yourRecording => 'Deine Aufnahme';

  @override
  String get sound => 'Klang';

  @override
  String get wakeToOwnSound => 'Wach auf mit deinem eigenen Klang';

  @override
  String get wakeToOwnSoundHint => 'Deine Stimme, ein Song, Spotify oder Live-Radio';

  @override
  String musicAdded(String name) {
    return '$name hinzugefügt. Wähle es als Klang für jeden Wecker.';
  }

  @override
  String get playlists => 'Playlists';

  @override
  String get likedSongs => 'Lieblingssongs';

  @override
  String get noPlaylists => 'Noch keine Playlists.';

  @override
  String get noLikedSongs => 'Noch keine Lieblingssongs.';

  @override
  String get needsMic => 'Quando? braucht das Mikrofon zum Aufnehmen.';

  @override
  String recordingN(int n) {
    return 'Aufnahme $n';
  }

  @override
  String couldNotAddFile(String error) {
    return 'Datei konnte nicht hinzugefügt werden: $error';
  }

  @override
  String get addSongLink => 'Song-Link hinzufügen';

  @override
  String get songLink => 'Song-Link';

  @override
  String get songLinkHowTo =>
      'Tippe in Spotify, Apple Music, YouTube, YouTube Music oder SoundCloud auf Teilen, dann auf Link kopieren, und füge ihn hier ein.';

  @override
  String get songNameHint => 'Name, z. B. Morgen-Playlist';

  @override
  String get whenAlarmGoesOffHeading => 'WENN DER WECKER LOSGEHT';

  @override
  String get playTheSong => 'Song abspielen';

  @override
  String get ringThenOpen => 'Klingeln, dann öffnen';

  @override
  String get playTheSongHint =>
      'Seine App öffnet sich und spielt ihn. Bleibt es 10 Sekunden still, klingelt stattdessen der Ersatzklang, damit du immer aufwachst. Wecker mit Aufgabe klingeln und öffnen ihn danach.';

  @override
  String get ringThenOpenHint => 'Der Ersatzklang klingelt. Stopp öffnet den Song in seiner App.';

  @override
  String get playForHeading => 'ABSPIELEN FÜR';

  @override
  String get pausesAfter => 'Quando? pausiert den Song danach mit der Pausetaste des Handys.';

  @override
  String get backupSoundHeading => 'ERSATZKLANG';

  @override
  String get notALink => 'Das sieht nicht wie ein Link aus.';

  @override
  String songOn(String app) {
    return 'Song auf $app';
  }

  @override
  String get theWeb => 'dem Web';

  @override
  String get pickFromYouTube => 'Aus meinem YouTube wählen';

  @override
  String get youTubeAndMusic => 'YouTube und YouTube Music';

  @override
  String get youTubeOn => 'Verbunden · gedrückt halten zum Abmelden';

  @override
  String get youTubeSignIn => 'Mit Google anmelden';

  @override
  String get addSongLinkInstead => 'Füge stattdessen einen Song-Link hinzu.';

  @override
  String get googleSignInFailed => 'Die Google-Anmeldung wurde nicht abgeschlossen. Versuch es noch mal.';

  @override
  String get myYouTube => 'Mein YouTube';

  @override
  String get spotifyDirectOn => 'Spotify-Direktwiedergabe ist an';

  @override
  String get spotifyDirect => 'Spotify-Direktwiedergabe';

  @override
  String get spotifyDirectOnHint => 'An · tippen zum Ausschalten';

  @override
  String get spotifyDirectHint => 'Spielt genau den Song. Benötigt Premium.';

  @override
  String get spotifyComingSoon => 'Bald verfügbar · benötigt Premium';

  @override
  String get spotifyFailed =>
      'Spotify hat sich nicht verbunden. Prüfe, ob die Spotify-App installiert ist, du angemeldet bist und Premium hast.';

  @override
  String get nameThisSound => 'Klang benennen';

  @override
  String get sounds => 'Klänge';

  @override
  String get soundsSentence =>
      'Wach auf mit deiner eigenen Stimme, einem Song, einer Playlist oder Live-Radio.';

  @override
  String stopTimer(String time) {
    return 'Stopp · $time';
  }

  @override
  String get record => 'Aufnehmen';

  @override
  String get addAFile => 'Datei hinzufügen';

  @override
  String get addSongLinkLong => 'Song-Link hinzufügen (Spotify, Apple Music, YouTube…)';

  @override
  String get musicAppsHeading => 'MUSIK-APPS';

  @override
  String get pickFromSpotify => 'Aus meinem Spotify wählen';

  @override
  String get yourPlaylistsAndLiked => 'Deine Playlists und Lieblingssongs';

  @override
  String get mySpotify => 'Mein Spotify';

  @override
  String get spotifySignInFailed => 'Anmeldung bei Spotify fehlgeschlagen.';

  @override
  String get appleMusicNote =>
      'Die Anmeldung kommt mit der iPhone-Version. Füge bis dahin einen Song-Link hinzu.';

  @override
  String noSignInNote(String service) {
    return '$service erlaubt keine Anmeldung aus anderen Apps. Füge stattdessen einen Song-Link hinzu.';
  }

  @override
  String get wakeToRadio => 'Mit Online-Radio aufwachen';

  @override
  String get soundsExplain =>
      'Bis zu 5 Minuten aufnehmen, eine Datei, einen Song-Link oder Live-Radio hinzufügen. Ein Ersatzton klingelt, falls etwas schiefgeht.';

  @override
  String get yourSoundsHeading => 'DEINE KLÄNGE';

  @override
  String playsIn(String app) {
    return 'Spielt in $app';
  }

  @override
  String opensIn(String app) {
    return 'Öffnet in $app';
  }

  @override
  String forSpan(String span) {
    return 'für $span';
  }

  @override
  String get defaultLabel => 'Standard';

  @override
  String get radioUnreachable => 'Das Radioverzeichnis ist nicht erreichbar. Prüfe deine Verbindung.';

  @override
  String get addStreamAddress => 'Stream-Adresse hinzufügen';

  @override
  String get notAStream => 'Das sieht nicht wie eine Stream-Adresse aus (sie beginnt mit http).';

  @override
  String get anyGenre => 'Jedes Genre';

  @override
  String get stationName => 'Sendername';

  @override
  String get closeSearch => 'Suche schließen';

  @override
  String get searchByName => 'Nach Name suchen';

  @override
  String get anywhere => 'Überall';

  @override
  String get noStations => 'Keine Sender gefunden. Probier ein anderes Genre oder Land.';

  @override
  String wakeUpTo(String name) {
    return 'Aufwachen mit $name';
  }

  @override
  String get notQuite => 'Nicht ganz. Versuch es noch mal.';

  @override
  String shabbatStopsItself(int n) {
    return 'Schabbatmodus: hört in $n Sekunden von selbst auf. Du musst das Handy nicht berühren.';
  }

  @override
  String get solveToSnooze => 'LÖSEN ZUM SCHLUMMERN';

  @override
  String get solveToStop => 'LÖSEN ZUM STOPPEN';

  @override
  String get answer => 'Antwort';

  @override
  String get snooze => 'Schlummern';

  @override
  String get stop => 'Stopp';

  @override
  String get shakeToSnooze => 'SCHÜTTELN ZUM SCHLUMMERN';

  @override
  String get shakeToStop => 'SCHÜTTELN ZUM STOPPEN';

  @override
  String get shakeHard => 'Schüttle das Handy kräftig, bis der Balken voll ist.';

  @override
  String get cantShake => 'Schütteln geht nicht? Löse eine Rechenaufgabe';

  @override
  String get pairsToSnooze => 'FINDE DIE PAARE ZUM SCHLUMMERN';

  @override
  String get pairsToStop => 'FINDE DIE PAARE ZUM STOPPEN';

  @override
  String get typeToSnooze => 'TIPPE DAS ZUM SCHLUMMERN';

  @override
  String get typeToStop => 'TIPPE DAS ZUM STOPPEN';

  @override
  String get scanToSnooze => 'SCANNE DEINEN CODE ZUM SCHLUMMERN';

  @override
  String get scanToStop => 'SCANNE DEINEN CODE ZUM STOPPEN';

  @override
  String ringAgainUnless(int n) {
    return 'Ich klingle in $n Minuten wieder, wenn du nicht unten tippst.';
  }

  @override
  String get imUp => 'Bin wach';

  @override
  String snoozeMin(int n) {
    return 'Schlummern $n Min.';
  }

  @override
  String snoozeMinLeft(int n, int left) {
    return 'Schlummern $n Min. · noch $left';
  }

  @override
  String get noSnoozesLeft => 'Kein Schlummern mehr übrig';

  @override
  String get stopThenOpen => 'Stopp · dann öffnen';

  @override
  String get startingSong => 'Dein Song startet';

  @override
  String wayToStop(String way) {
    return '$way zum Stoppen';
  }

  @override
  String wayToSnooze(String way) {
    return '$way zum Schlummern';
  }

  @override
  String ringsForMore(int n) {
    return 'Klingelt noch $n Sekunden';
  }

  @override
  String get leftToRing => 'verbleibend';

  @override
  String get wayVolumeButtons => 'Lautstärketasten';

  @override
  String get wayShake => 'Handy schütteln';

  @override
  String get taskNothing => 'Nichts';

  @override
  String get taskSum => 'Rechenaufgabe lösen';

  @override
  String get taskShake => '30-mal schütteln';

  @override
  String get taskMemory => 'Memory';

  @override
  String get taskPhrase => 'Satz tippen';

  @override
  String get taskScan => 'Code scannen';

  @override
  String get noLimit => 'unbegrenzt';

  @override
  String upToTimes(int n) {
    return 'bis zu $n×';
  }

  @override
  String shorterEachTime(int n) {
    return 'jedes Mal $n Min. kürzer';
  }

  @override
  String autoSnoozeAfter(int n) {
    return 'schlummert nach $n Min. von selbst';
  }

  @override
  String get card => 'Karte';

  @override
  String get hiddenCard => 'Verdeckte Karte';

  @override
  String get phrase1 => 'Ich bin wach und der Tag gehört mir';

  @override
  String get phrase2 => 'Wenn nicht jetzt, wann dann';

  @override
  String get phrase3 => 'Guten Morgen an mich und alle, die ich liebe';

  @override
  String get phrase4 => 'Meine Füße stehen auf dem Boden und ich bin auf';

  @override
  String get phrase5 => 'Heute fange ich neu an';

  @override
  String get notQuiteWords => 'Nicht ganz, prüfe jedes Wort.';

  @override
  String get typeItHere => 'Hier tippen';

  @override
  String get differentCode => 'Das ist ein anderer Code.';

  @override
  String get cameraUnavailable => 'Die Kamera ist nicht verfügbar.';

  @override
  String get cantScan => 'Scannen geht nicht? Löse eine Rechenaufgabe';

  @override
  String get saveCodeToScan => 'Code zum Scannen speichern';

  @override
  String get saveCodeHint =>
      'Richte die Kamera auf einen Barcode oder QR-Code an einem Ort, zu dem du gehen musst, etwa eine Packung in der Küche oder die Zahnpasta im Bad. Zum Stoppen des Weckers scannst du ihn erneut.';

  @override
  String get cameraUnavailableSettings =>
      'Die Kamera ist nicht verfügbar. Erlaube den Kamerazugriff in den Einstellungen.';

  @override
  String gentleToGo(int n) {
    return 'Sanftes Wecken · noch $n Min.';
  }

  @override
  String previewBody(String body) {
    return 'Vorschau · $body';
  }

  @override
  String snoozedBody(String body) {
    return 'Geschlummert: $body';
  }

  @override
  String get areYouUp => 'Bist du wach?';

  @override
  String get tapImUp => 'Tippe „Bin wach“ zum Stoppen';

  @override
  String get volume => 'Lautstärke';

  @override
  String get wakeCheckOn => 'Wachkontrolle an';

  @override
  String get stopsAtOnce => 'Stoppt sofort';

  @override
  String get ringsAgainIfNotUp => 'Klingelt erneut, wenn du nicht aufstehst';

  @override
  String get openAppAfter => 'Danach eine App öffnen';

  @override
  String get noTask => 'Keine Aufgabe';

  @override
  String get codeSaved => 'Code gespeichert';

  @override
  String get tapToSaveDifferent => 'Tippen, um einen anderen zu speichern';

  @override
  String get controlsHeading => 'STEUERUNG';

  @override
  String get onScreen => 'Auf dem Bildschirm';

  @override
  String get taskHeading => 'AUFGABE';

  @override
  String get none => 'Keine';

  @override
  String get snoozeSentence => 'Noch fünf Minuten? Wähle wie lange, wie oft und was es kostet.';

  @override
  String get settingsHeading => 'EINSTELLUNGEN';

  @override
  String get snoozeTime => 'Schlummerdauer';

  @override
  String get snoozeTimeHint => 'Wie lange das erste Schlummern dauert';

  @override
  String get shortenSnoozes => 'Weiteres Schlummern verkürzen';

  @override
  String get shortenSnoozesHint => 'Jedes Schlummern nach dem ersten ist um so viel kürzer';

  @override
  String get autoSnooze => 'Auto-Schlummern';

  @override
  String get autoSnoozeHint => 'Wenn du ihn nicht berührst, schlummert er von selbst nach';

  @override
  String get never => 'Nie';

  @override
  String get snoozeLimit => 'Schlummerlimit';

  @override
  String get snoozeLimitHint => 'Wie oft du schlummern kannst';

  @override
  String get unlimited => 'Unbegrenzt';

  @override
  String get useSnoozeFromSettings => 'Schlummern aus den Einstellungen verwenden';

  @override
  String get stopSentence => 'Wie du den Wecker ausschaltest und was du vorher tun musst.';

  @override
  String get shabbatNoTask =>
      'Am Schabbat und an Feiertagen hören Wecker von selbst auf und verlangen nie eine Aufgabe.';

  @override
  String get volumeSentence => 'Wie laut er klingelt und wie sanft er dahin kommt.';

  @override
  String get openAfterAlarm => 'Nach dem Wecker öffnen';

  @override
  String get pickAnApp => 'App wählen';

  @override
  String get orPasteLink => 'Oder Link einfügen: https://…';

  @override
  String get useThisLink => 'Diesen Link verwenden';

  @override
  String get noAppsFound => 'Keine Apps gefunden.';

  @override
  String get weather => 'Wetter';

  @override
  String get news => 'Nachrichten';

  @override
  String get usePhoneVolume => 'Wecklautstärke des Handys verwenden';

  @override
  String get setsPhoneVolume => 'Stellt die Wecklautstärke des Handys beim Klingeln ein und danach zurück.';

  @override
  String get fadeInOff => 'Einblenden: aus, sofort volle Lautstärke';

  @override
  String fadeInOver(String span) {
    return 'Einblenden über $span';
  }

  @override
  String get fadeOutOff => 'Ausblenden: aus';

  @override
  String fadeOutOver(String span) {
    return 'Ausblenden über die letzten $span';
  }

  @override
  String get fadesExplain =>
      'Ausgeblendet wird, wenn der Wecker von selbst aufhört. Sind die Überblendungen länger als das Klingeln, werden beide passend gekürzt.';

  @override
  String get soundSoftChime => 'Sanftes Glockenspiel';

  @override
  String get soundMorningRise => 'Morgenröte';

  @override
  String get soundClassicBeep => 'Klassischer Piepton';

  @override
  String get calmCity => 'Ruhiger Stadtmorgen';

  @override
  String get calmBirds => 'Vögel im Morgengrauen';

  @override
  String get calmWaves => 'Wellen am Ufer';

  @override
  String get calmRain => 'Sanfter Regen';

  @override
  String get calmStream => 'Waldbach';

  @override
  String get calmWind => 'Sanfter Wind';

  @override
  String get calmFire => 'Knisterndes Feuer';

  @override
  String get calmNight => 'Sommernacht';

  @override
  String get publicDomain => 'Gemeinfrei';

  @override
  String get phoneVolume => 'Handy-Lautstärke';

  @override
  String fadesIn(String span) {
    return 'blendet in $span ein';
  }

  @override
  String fadesOut(String span) {
    return 'blendet in $span aus';
  }

  @override
  String get noFade => 'ohne Überblendung';

  @override
  String minSecShort(int m, int s) {
    return '$m Min. $s s';
  }

  @override
  String get happensRings => 'Klingelt';

  @override
  String get happensStopped => 'Du stoppst ihn';

  @override
  String get happensSnoozed => 'Du schlummerst';

  @override
  String get happensAutoStopped => 'Er hört von selbst auf';

  @override
  String get eventLower => 'Ereignis';

  @override
  String get appTest => 'Quando?-Test';

  @override
  String get pushoverConnected => 'Pushover ist verbunden';

  @override
  String get webhookConnected => 'Webhook ist verbunden';

  @override
  String pushoverSaid(int code, String body) {
    return 'Pushover meldet $code: $body';
  }

  @override
  String couldNotReachPushover(String error) {
    return 'Pushover nicht erreichbar ($error)';
  }

  @override
  String itAnswered(int code) {
    return 'Antwort $code';
  }

  @override
  String couldNotReachIt(String error) {
    return 'Nicht erreichbar ($error)';
  }

  @override
  String get calendarNotAllowed => 'Der Kalenderzugriff wurde nicht erlaubt.';

  @override
  String get playlist => 'Playlist';

  @override
  String songCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: '$n Songs', one: '1 Song');
    return '$_temp0';
  }

  @override
  String get spotifySaidNo =>
      'Spotify hat abgelehnt. Setze im Spotify-Dashboard für Quando? ein Häkchen bei Web API und füge dein Konto unter User Management hinzu.';

  @override
  String serviceDidntAnswer(String service, int code) {
    return '$service hat nicht geantwortet ($code).';
  }

  @override
  String get youTubeSaidNo =>
      'YouTube hat abgelehnt. Prüfe, ob dein Google-Konto Testnutzer im Projekt Quando ist.';

  @override
  String get event => 'Termin';

  @override
  String eventEnds(String title) {
    return '$title (Ende)';
  }

  @override
  String foundSoundsDevices(int s, int d) {
    return '$s Klänge und $d Geräte gefunden.';
  }

  @override
  String get sentCheckDevices => 'Gesendet. Schau auf deinen anderen Geräten.';

  @override
  String sentTo(String name) {
    return 'An $name gesendet.';
  }

  @override
  String get zapierHowTo =>
      'Erstelle in Zapier einen Zap, der mit „Webhooks by Zapier → Catch Hook“ beginnt, und füge seine URL hier ein.';

  @override
  String get catchHookUrl => 'Catch-Hook-URL';

  @override
  String get iftttHowTo =>
      'Erstelle in IFTTT ein Applet, das mit „Webhooks → Receive a web request with a JSON payload“ beginnt. Verwende hier denselben Ereignisnamen. Dein Schlüssel steht auf ifttt.com/maker_webhooks/settings.';

  @override
  String get eventName => 'Ereignisname';

  @override
  String get webhooksKey => 'Webhooks-Schlüssel';

  @override
  String get webhookHowTo => 'Quando? sendet einen JSON-POST an diese Adresse.';

  @override
  String get connectionsSentence =>
      'Sag deinen anderen Apps und Geräten Bescheid, wenn ein Wecker klingelt, stoppt oder schlummert.';

  @override
  String get pushWhenRings => 'Push senden, wenn ein Wecker klingelt';

  @override
  String get pushWhenRingsHint => 'An deine anderen Handys, Tablet, Uhr oder Computer';

  @override
  String get yourUserKey => 'Dein User Key';

  @override
  String get appToken => 'App-Token';

  @override
  String get soundAndDevicesHeading => 'KLANG UND GERÄTE';

  @override
  String get loading => 'Lädt…';

  @override
  String get loadFromPushover => 'Von Pushover laden';

  @override
  String get soundItPlays => 'Abgespielter Klang';

  @override
  String get myPushoverDefault => 'Mein Pushover-Standard';

  @override
  String get pushoverOwnSounds =>
      'Eigene Klänge erscheinen hier, nachdem du sie auf pushover.net/sounds hochgeladen hast.';

  @override
  String get allMyDevices => 'Alle meine Geräte';

  @override
  String get pushoverOnThisPhone =>
      'Installiere die Pushover-App auch auf diesem Handy, dann klingelt es hier mit deinem Pushover-Klang.';

  @override
  String get priority => 'Priorität';

  @override
  String get priorityNormal => 'Normal';

  @override
  String get priorityHigh => 'Hoch: auch in Ruhezeiten';

  @override
  String get priorityEmergency => 'Notfall: wiederholt bis zur Bestätigung';

  @override
  String get sending => 'Sendet…';

  @override
  String get sendATest => 'Test senden';

  @override
  String get findUserKey => 'Meinen User Key finden';

  @override
  String get makeAppToken => 'App-Token erstellen';

  @override
  String get webhooksHeading => 'ZAPIER, IFTTT UND WEBHOOKS';

  @override
  String get webhooksExplain =>
      'Starte alles Mögliche, wenn ein Wecker klingelt oder du ihn stoppst: Licht an, Aufwachzeit notieren, jemandem schreiben.';

  @override
  String get sendWhenAlarm => 'Senden, wenn der Wecker:';

  @override
  String get pauseOnShabbat => 'An Schabbat und Feiertagen pausieren';

  @override
  String get pauseOnShabbatHint => 'Für Wecker vom Kerzenzünden bis zur Hawdala wird nichts gesendet';

  @override
  String get webhookPayloadNote =>
      'Jede Nachricht enthält: event (ring, stopped, snoozed, auto_stopped), title, body, time, shabbat und snoozes. Schlüssel bleiben auf diesem Handy.';

  @override
  String get today => 'Heute';

  @override
  String get tomorrow => 'Morgen';

  @override
  String get notAWebAddress => 'Das sieht nicht wie eine Webadresse mit https:// aus';

  @override
  String get language => 'Sprache';

  @override
  String get phoneLanguage => 'Sprache des Handys';

  @override
  String get ringQuote => 'Wenn nicht jetzt, wann dann?';

  @override
  String get ringQuoteBy => 'Hillel';

  @override
  String get quotesTitle => 'Zitate über die Zeit';

  @override
  String get quotesHint =>
      'Wähle, woher sie kommen. Eines für jede Tageszeit; tippe auf das Zitat für ein anderes.';

  @override
  String get quotesOff => 'Aus';

  @override
  String get quoteSongs => 'Lieder';

  @override
  String get quoteMovies => 'Filme';

  @override
  String get quoteLiterature => 'Bücher und Gedichte';

  @override
  String get quoteTanakh => 'Tanach (Hebräische Bibel)';

  @override
  String get quoteSages => 'Talmud und Weise';

  @override
  String get quoteSpeeches => 'Berühmte Reden';

  @override
  String get quotePhilosophy => 'Philosophen';

  @override
  String get quoteProverbs => 'Sprichwörter';

  @override
  String get quotesAlso => 'Auch zeigen';

  @override
  String get quoteCarnaval => 'Karneval';

  @override
  String get quoteCarnavalHint => 'Lieder und Sprüche zum Karneval in Brasilien';

  @override
  String get quoteNearMe => 'In meiner Nähe';

  @override
  String get quoteNearMeHint => 'Dichter und Tage deines Ortes, nach Zeitzone und Schabbat-Stadt';

  @override
  String get quoteSiddur => 'Siddur (Gebetbuch)';

  @override
  String weeklyParasha(String name) {
    return 'Parascha $name';
  }

  @override
  String poweredBy(String name) {
    return 'powered by $name';
  }

  @override
  String get syncTitle => 'Meine Geräte synchronisieren';

  @override
  String get syncHint =>
      'Melde dich mit Google an, damit Wecker und Einstellungen auf allen deinen Geräten gleich bleiben.';

  @override
  String syncOn(String email) {
    return 'On · $email';
  }

  @override
  String get syncWorking => 'Connecting…';

  @override
  String get syncNotAllowed => 'This Google account can\'t sync.';

  @override
  String get syncFailed => 'Verbindung fehlgeschlagen. Tippe, um es erneut zu versuchen.';

  @override
  String get syncStop => 'Stop syncing';

  @override
  String get syncNotSetUp => 'Die Synchronisierung ist in dieser Version noch nicht eingerichtet.';

  @override
  String get ringTheseAfterAll => 'Doch klingeln lassen';

  @override
  String skipTheseDay(int n) {
    return 'Diese $n heute überspringen';
  }

  @override
  String turnOffNamed(String name) {
    return '„$name“ ausschalten';
  }

  @override
  String turnOnNamed(String name) {
    return '„$name“ einschalten';
  }

  @override
  String turnedOffNamed(String name) {
    return '„$name“ ausgeschaltet';
  }

  @override
  String removeTimeFrom(String time, String name) {
    return '„$time“ aus „$name“ entfernen';
  }

  @override
  String removedTimeFrom(String time, String name) {
    return '„$time“ aus „$name“ entfernt';
  }

  @override
  String get moveToGroup => 'In eine Gruppe verschieben';

  @override
  String inGroupMove(String group) {
    return 'In „$group“ verschieben';
  }

  @override
  String movedToGroup(String group) {
    return 'In „$group“ verschoben';
  }

  @override
  String deleteNamed(String name) {
    return '„$name“ löschen';
  }

  @override
  String get signInWithGoogle => 'Mit Google anmelden';

  @override
  String get signOut => 'Sign out';

  @override
  String get signInWithEmail => 'Mit E-Mail anmelden';

  @override
  String get signIn => 'Sign in';

  @override
  String get createAccount => 'Konto erstellen';

  @override
  String get haveAccount => 'Ich habe ein Konto';

  @override
  String get forgotPassword => 'Passwort vergessen?';

  @override
  String get email => 'Email';

  @override
  String get password => 'Password';

  @override
  String get passwordResetSent => 'Wir haben dir einen Link zum Wählen eines neuen Passworts geschickt.';

  @override
  String emailCheckInbox(String email) {
    return 'Wir haben einen Link an $email geschickt. Öffne ihn, komm dann zurück und tippe auf „Ich habe bestätigt“.';
  }

  @override
  String get emailConfirmed => 'Ich habe bestätigt';

  @override
  String get emailNotYet => 'Noch nicht bestätigt. Öffne zuerst den Link in der E-Mail.';

  @override
  String get emailSendAgain => 'E-Mail erneut senden';

  @override
  String get emailSentAgain => 'Gesendet. Sieh in deinem Posteingang und im Spam-Ordner nach.';

  @override
  String get emailInvalid => 'Das sieht nicht nach einer E-Mail-Adresse aus.';

  @override
  String get emailWrong => 'Falsche E-Mail oder falsches Passwort.';

  @override
  String get emailInUse =>
      'Mit dieser E-Mail-Adresse gibt es schon ein Konto. Melde dich stattdessen an oder nutze Google, falls du es mit Google erstellt hast.';

  @override
  String get passwordWeak => 'Wähle ein Passwort mit mindestens 6 Zeichen.';

  @override
  String get emailNotSwitchedOn => 'Die Anmeldung per E-Mail ist noch nicht aktiviert.';

  @override
  String get tooManyTries => 'Zu viele Versuche. Warte ein paar Minuten.';

  @override
  String get spotifyLibrary => 'Spotify';

  @override
  String get spotifyLibrarySignIn => 'Playlists, Lieblingssongs und Suche';

  @override
  String get spotifyLibraryOn => 'Verbunden · gedrückt halten zum Abmelden';

  @override
  String spotifyLoginError(String reason) {
    return 'Spotify-Anmeldung hat nicht geklappt: $reason';
  }

  @override
  String googleSignInError(String reason) {
    return 'Google-Anmeldung hat nicht geklappt: $reason';
  }

  @override
  String get searchSongsHint => 'Songs, Künstler, Playlists suchen';

  @override
  String nothingFound(String query) {
    return 'Nichts gefunden für „$query“.';
  }

  @override
  String get deliveryTitle => 'Ausgabe';

  @override
  String get deliveryLocal => 'Lokaler Ton';

  @override
  String get deliveryBoth => 'Beides';

  @override
  String get deliveryConnect => 'Pushover verbinden';

  @override
  String get deliveryLoadFailed => 'Töne und Geräte konnten nicht geladen werden. Erneut versuchen.';

  @override
  String get deliveryBothHint => 'Der lokale Ton klingelt auch bei einem Pushover-Fehler.';

  @override
  String get deliveryPushHint => 'Nur Pushover. Dieses Gerät muss beim Auslösen online sein.';

  @override
  String get deliveryFallback =>
      'Bei getrennter oder pausierter Pushover-Verbindung bleibt der lokale Ton aktiv.';

  @override
  String get deliveryReset => 'Bisherige Einstellungen verwenden';

  @override
  String get beforeShabbat => 'Vor dem Schabbat';

  @override
  String get preparationReminders => 'Vorbereitungserinnerungen';

  @override
  String get skipThisWeek => 'Diese Woche überspringen';

  @override
  String get restoreThisWeek => 'Diese Woche wiederherstellen';

  @override
  String get allAlarms => 'All alarms';

  @override
  String get timesAndSound => 'Zeiten & Ton';

  @override
  String get changeCity => 'Change city';

  @override
  String get useMyLocation => 'Meinen Standort verwenden';

  @override
  String get locationUnavailable =>
      'Der Standort ist vorübergehend nicht verfügbar. Versuche es erneut oder wähle eine Stadt.';

  @override
  String get locationReview => 'Diesen Standort bestätigen';

  @override
  String get locationDeviceOnly =>
      'Dieser Standort wird nur auf diesem Gerät gespeichert. Prüfe Zeitzone und Israel-Einstellung, bevor du diese Zeiten nutzt.';

  @override
  String timesIn(String city, String zone) {
    return '$city · $zone · Ortszeit';
  }

  @override
  String get preparationOff =>
      'Vorbereitungserinnerungen sind aus. Hawdala und normale Wecker bleiben unverändert.';

  @override
  String get preparationSkipped =>
      'Vorbereitungserinnerungen sind diese Woche übersprungen. Deine Wocheneinstellungen bleiben erhalten.';

  @override
  String get shabbatControls => 'Schabbat-Steuerung';

  @override
  String get duringAfterShabbat => 'Während / nach dem Schabbat';

  @override
  String locationCoordinates(String latitude, String longitude) {
    return 'Breite $latitude · Länge $longitude';
  }

  @override
  String get currentLocation => 'Aktueller Standort';

  @override
  String get testPushoverSound => 'Ton auf Pushover testen';

  @override
  String get pushoverSoundTestHint =>
      'Spielt den gewählten Ton auf deinen gewählten Pushover-Geräten ab. Die Einstellungen für lautlos und Ruhezeiten gelten weiterhin.';

  @override
  String get pushoverShareDevices => 'Zugangsdaten mit meinen Geräten teilen';

  @override
  String get pushoverShareHint =>
      'Dein Pushover-User-Key und dein App-Token können deinem angemeldeten Konto in Quando? und Matai? folgen.';

  @override
  String get pushoverShareQueued => 'Zugangsdaten für deine angemeldeten Geräte vorgemerkt.';

  @override
  String get pushoverShareSignIn =>
      'Melde dich auf jedem Gerät im selben App-Konto an, um Pushover-Zugangsdaten zu teilen.';

  @override
  String get smartHomeHeading => 'Smart home';

  @override
  String get smartHomeHint =>
      'Tuya-Szenen direkt ausführen oder eigene Home-Assistant- oder Node-RED-Automationen verbinden.';

  @override
  String get shareServices => 'Dienstverbindungen teilen';

  @override
  String get shareServicesHint =>
      'Nutze auf deinen Geräten dasselbe App-Konto, um Verbindungen zu Pushover, Tuya, Spotify-Bibliothek und Automationen zu teilen. YouTube und Geräteberechtigungen müssen eventuell auf jedem Gerät bestätigt werden.';

  @override
  String get tuyaSetupHint =>
      'Nutze dein verknüpftes Tuya-Entwicklerprojekt. Gib Rechenzentrum, Access ID, Access Secret und die UID ein, die unter „Link App Account“ steht. Home Assistant ist nicht nötig.';

  @override
  String get tuyaDataCenter => 'Data center';

  @override
  String get tuyaUserId => 'UID des verknüpften Kontos';

  @override
  String get tuyaAccessId => 'Access ID / Client ID';

  @override
  String get tuyaAccessSecret => 'Access Secret / Client Secret';

  @override
  String get tuyaLoadScenes => 'Load scenes';

  @override
  String get tuyaNoScenes =>
      'Keine verfügbaren Tap-to-Run-Szenen gefunden. Prüfe das verknüpfte Konto, das Rechenzentrum und die Berechtigungen der Szenen-API.';

  @override
  String get tuyaRunNow => 'Szene jetzt ausführen';

  @override
  String get tuyaRunConfirm => 'Diese Szene jetzt auf deinen Tuya-Geräten ausführen?';

  @override
  String get tuyaSent => 'Tuya hat den Szenenbefehl akzeptiert. Prüfe deine Geräte.';

  @override
  String get tuyaFailed =>
      'Tuya konnte die Anfrage nicht abschließen. Prüfe Projektberechtigungen, Rechenzentrum und Abo. Fehler:';

  @override
  String get tuyaAlarmScene => 'Tuya-Szene, wenn dieser Wecker klingelt';

  @override
  String get homeAssistantHowTo =>
      'Erstelle in Home Assistant eine Automation mit einem Webhook-Trigger, der POST und JSON akzeptiert. Füge die URL hier ein. Wähle deine Aktionen über das Weckerereignis (ring, stopped, snoozed oder auto_stopped). Neue Geräte erhalten diese Verbindung ausgeschaltet.';

  @override
  String get nodeRedHowTo =>
      'Nutze einen Node-RED-„HTTP In“-Knoten, der POST akzeptiert, gefolgt von deiner Automation und einem „HTTP Response“-Knoten. Füge den Endpunkt hier ein. Lokale HTTP-Hubs und HTTPS-Endpunkte werden unterstützt.';

  @override
  String get smartHomeConnect => 'Smart-Home-Dienst verbinden';

  @override
  String get automationTestHint => 'Beim Testen wird die verbundene Automation sofort ausgeführt.';

  @override
  String get smartHomeDeviceOn => 'Smart-Home-Aktionen der Wecker auf diesem Gerät ausführen';

  @override
  String get smartHomeDeviceHint =>
      'Wähle ein Gerät, auf dem deine Automationen laufen. Verbindungen werden geteilt; dieser Schalter gilt nur für dieses Gerät.';

  @override
  String get smartHomeDeviceOff =>
      'Wecker-Aktionen sind auf diesem Gerät aus. Aktiviere sie unter Verbindungen; manuelle Szenentests funktionieren weiterhin.';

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
  String get weatherSwipeHint => 'Zwischen Himmel und Wetter wischen';

  @override
  String get parashaHeading => 'Wöchentliche Parascha';

  @override
  String get dailyStudyHeading => 'Tägliches Lernen';

  @override
  String get courseDaf => 'Daf Yomi';

  @override
  String get courseRambam1 => 'Rambam · 1 Kapitel/Tag';

  @override
  String get courseRambam3 => 'Rambam · 3 Kapitel/Tag';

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
  String get moonAlwaysUp => 'Mond den ganzen Tag über dem Horizont';

  @override
  String get moonAlwaysDown => 'Mond den ganzen Tag unter dem Horizont';

  @override
  String get noRiseToday => 'Heute kein Aufgang';

  @override
  String get noSetToday => 'No set today';

  @override
  String get moonNew => 'New moon';

  @override
  String get moonWaxingCrescent => 'Zunehmende Sichel';

  @override
  String get moonFirstQuarter => 'Erstes Viertel';

  @override
  String get moonWaxingGibbous => 'Zunehmender Mond';

  @override
  String get moonFull => 'Full moon';

  @override
  String get moonWaningGibbous => 'Abnehmender Mond';

  @override
  String get moonLastQuarter => 'Last quarter';

  @override
  String get moonWaningCrescent => 'Abnehmende Sichel';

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
  String get weatherThunder => 'Gewitter';

  @override
  String get weatherUnavailable => 'Wetter vorübergehend nicht verfügbar';

  @override
  String get weatherCached => 'Gespeicherte Vorhersage';

  @override
  String get weatherUpdated => 'Updated';

  @override
  String get weatherForecast => 'Forecast';

  @override
  String get weatherThunderExpected => 'Gewitter vorhergesagt';

  @override
  String get learningUnavailable => 'Verbinde dich, um den Lernplan dieses Monats zu laden';

  @override
  String get festivalReading => 'Festtags-Toralesung';

  @override
  String get learningCalendarSource => 'Lernkalender · Hebcal · CC BY 4.0';

  @override
  String get weatherSource => 'Vorhersage · MET Norway · CC BY 4.0';

  @override
  String get weatherConsent =>
      'Wetter für die ausgewählte Stadt. Verwendet gerundete Koordinaten mit MET Norway.';

  @override
  String get learningConsent =>
      'Rambam- und andere Lernpläne werden von Hebcal geladen und für die Offline-Nutzung gespeichert.';

  @override
  String get homeRefresh => 'Refresh';

  @override
  String get skyTimezone => 'My timezone';

  @override
  String get skyShabbat => 'Shabbat city';

  @override
  String get skyReferenceCity => 'Referenzstadt für die Zeitzone';

  @override
  String get skyChooseCity => 'Himmelsstadt wählen';

  @override
  String get skyCityExplain =>
      'Sonne und Mond verwenden die Koordinaten dieser Stadt. Deine Schabbat-Stadt und die Zeitzone deiner Wecker bleiben wie gewählt.';

  @override
  String get skySun => 'Sun today';

  @override
  String get skyMoon => 'Moon today';

  @override
  String get moonAboveHorizon => 'Mond über dem Horizont';

  @override
  String get moonBelowHorizon => 'Mond unter dem Horizont';

  @override
  String get moonNextNew => 'Nächster Neumond';

  @override
  String get moonNextFull => 'Nächster Vollmond';

  @override
  String get locationServicesOff =>
      'Ortungsdienste sind aus. Schalte sie in den Einstellungen ein oder wähle eine Stadt.';

  @override
  String get locationDenied =>
      'Der Standortzugriff wurde verweigert. Erlaube ihn in den Einstellungen oder wähle eine Stadt.';

  @override
  String get locationTimedOut =>
      'Noch keine Ortung. Lass auf dem Mac WLAN eingeschaltet und versuche es erneut, oder wähle eine Stadt.';

  @override
  String get locationTimeZoneUnavailable =>
      'Nutze eine Stadt in der gewählten Zeitzone oder folge der Zeitzone deines Geräts, bevor du den Standort nutzt.';

  @override
  String get locationSettings => 'Standorteinstellungen öffnen';

  @override
  String get locationLooking => 'Standort wird ermittelt …';

  @override
  String get skyMoonDisplay => 'Mond anzeigen: Auf- und Untergang und Phase';

  @override
  String get tuyaConsumerPending =>
      'Die Kontoanmeldung ist in dieser Version noch nicht verfügbar. Wenn du schon ein Tuya-Entwicklerprojekt hast, nutze die erweiterte Einrichtung.';

  @override
  String get tuyaAdvanced => 'Erweiterte Einrichtung';

  @override
  String get tuyaSignInTitle => 'Mit deinem Smart-Life-Konto anmelden';

  @override
  String get tuyaSignInHint =>
      'Nutze dasselbe Land, dieselbe E-Mail oder Telefonnummer und dasselbe Passwort wie in der Smart-Life- oder Tuya-Smart-App. Das Konto muss bereits mit deinem Tuya-Projekt verknüpft sein. Das Passwort geht nur an Tuya und wird nie gespeichert.';

  @override
  String get tuyaCountryCode => 'Ländervorwahl (Brasilien 55, USA 1)';

  @override
  String get tuyaAccount => 'Smart-Life-E-Mail oder -Telefonnummer';

  @override
  String get tuyaPassword => 'Smart-Life-Passwort';

  @override
  String get tuyaSignIn => 'Anmelden und Szenen laden';

  @override
  String get tuyaRelayUrl => 'Adresse des Quando-Tuya-Relays (https)';

  @override
  String get tuyaRelayHint =>
      'Nutze Land, E-Mail oder Telefonnummer und Passwort deines Smart-Life- oder Tuya-Smart-Kontos. Sie gehen einmal an Quandos Tuya-Relay und werden nicht gespeichert. Du musst in deinem Quando-Konto angemeldet sein.';

  @override
  String get tuyaGoogleHint =>
      'Bei Smart Life mit Google oder Apple angemeldet? Tippe in Smart Life auf „Passwort vergessen“, lege ein Passwort fest und nutze es hier.';

  @override
  String get tuyaLinked => 'Smart-Life-Konto verknüpft';

  @override
  String get tuyaUnlink => 'Trennen';

  @override
  String get tuyaNeedsAccount => 'Melde dich zuerst in den Einstellungen bei deinem Quando-Konto an.';

  @override
  String get roshHodeshHeading => 'Rosh Hodesh';

  @override
  String get roshHodeshExplain =>
      'Zeigt den ersten Tag oder die zwei Tage des nächsten hebräischen Monats auf dem Startbildschirm.';

  @override
  String get roshHodeshNext => 'Nächster Rosch Chodesch';

  @override
  String get roshHodeshBegins => 'Beginnt bei Sonnenuntergang am';

  @override
  String get openParashaSefaria => 'Diesen Toraabschnitt auf Sefaria lesen';

  @override
  String get skyMyLocation => 'My location';

  @override
  String get skyLocationLocalTimes =>
      'Die Himmelszeiten nutzen die Zeitzone dieses Standorts. Die Zeitzone deiner Wecker und deine Schabbat-Stadt bleiben unverändert. Nur auf diesem Gerät gespeichert.';

  @override
  String get musicRingDurationHint =>
      'Die Wiedergabe folgt der Klingeldauer dieses Weckers und endet mit Stopp oder Schlummern.';

  @override
  String get musicBackupPlaying => 'Die Musik konnte nicht starten. Der lokale Weckton wird abgespielt.';

  @override
  String desktopMusicConnect(String service) {
    return '$service-App verbinden';
  }

  @override
  String desktopMusicOn(String service) {
    return 'Mit $service verbunden · gedrückt halten zum Trennen';
  }

  @override
  String get musicSongs => 'Titel';

  @override
  String get noMusicSongs => 'Keine Titel in deiner Musikmediathek gefunden.';

  @override
  String serviceConnectUnavailable(String service) {
    return '$service-Link hinzufügen · öffnet nach dem Wecker';
  }

  @override
  String get soundCloudWidgetNote => 'Öffentlichen Link hinzufügen';

  @override
  String get youtubePlayerHint =>
      'YouTube spielt Videos in einem sichtbaren Player ab. Wird er verborgen oder kann er nicht abspielen, läuft der lokale Weckton weiter.';

  @override
  String get musicPreviewFailed =>
      'Dieser Ton konnte nicht abgespielt werden. Prüfe die Verbindung oder versuche einen anderen Titel oder Sender.';

  @override
  String get skyMoonPhase => 'Mondphase';

  @override
  String get skyMoonDetailsDisplay => 'Seite zur Mondphase hinzufügen';

  @override
  String get skyMoonDetailsHint => 'Dorthin wischen oder jederzeit auf die Mondkarte tippen';

  @override
  String get moonRises => 'Aufgang';

  @override
  String get moonSets => 'Untergang';

  @override
  String moonLunarDay(int day) {
    return 'Tag $day von 29,5 in diesem Mondmonat';
  }

  @override
  String get moonDetailsOpen => 'Mondphase öffnen';

  @override
  String get musicPlaylists => 'Musik-Playlists';

  @override
  String get videoPlaylists => 'Video-Playlists';

  @override
  String get likedVideos => 'Lieblingsvideos';

  @override
  String get wholePlaylist => 'Mit der ganzen Playlist aufwachen';

  @override
  String get noSongsInPlaylist => 'Hier gibt es keine abspielbaren Songs.';

  @override
  String get hebrewNamesHeading => 'Schreibweise von Parascha und Monaten';

  @override
  String get hebrewNamesIsraeli => 'Israelisch';

  @override
  String get hebrewNamesAshkenazi => 'Aschkenasisch';

  @override
  String pickFromService(String service) {
    return 'Aus meinem $service wählen';
  }

  @override
  String get weatherTonight => 'Heute Abend';

  @override
  String get weatherTomorrowMorning => 'Morgen früh';

  @override
  String weatherUntilAbout(String time) {
    return 'bis etwa $time';
  }

  @override
  String get weatherSunBehindClouds => 'Sonne hinter Wolken';

  @override
  String get keysLockTitle => 'Schlüssel auf deinen Geräten';

  @override
  String get keysLockOff =>
      'Deine Dienst-Schlüssel bleiben auf diesem Gerät. Wähle eine Sync-Passphrase, um sie verschlüsselt an deine anderen Geräte zu senden.';

  @override
  String get keysLockOn =>
      'Deine Dienst-Schlüssel werden mit deiner Sync-Passphrase verschlüsselt, bevor sie dieses Gerät verlassen. Niemand sonst, nicht einmal Google, kann sie lesen.';

  @override
  String get keysLockWaiting =>
      'Schlüssel von deinem anderen Gerät sind hier angekommen, gesperrt. Gib deine Sync-Passphrase ein, um sie zu öffnen.';

  @override
  String get keysSetPassphrase => 'Passphrase wählen';

  @override
  String get keysChangePassphrase => 'Passphrase ändern';

  @override
  String get keysUnlock => 'Schlüssel entsperren';

  @override
  String get keysStartOver => 'Vergessen? Neu anfangen';

  @override
  String get keysStartOverHint =>
      'Neu anfangen sendet die Schlüssel dieses Geräts mit einer neuen Passphrase. Deine anderen Geräte fragen nach der neuen.';

  @override
  String get keysPassphrase => 'Sync-Passphrase';

  @override
  String get keysPassphraseAgain => 'Noch einmal eingeben';

  @override
  String keysPassphraseShort(int count) {
    return 'Mindestens $count Zeichen.';
  }

  @override
  String get keysPassphraseMismatch => 'Die beiden stimmen nicht überein.';

  @override
  String get keysPassphraseWrong => 'Diese Passphrase öffnet diese Schlüssel nicht.';

  @override
  String get keysPassphraseNote =>
      'Schreib sie auf: Wenn du sie vergisst, kann sie niemand wiederherstellen, und du gibst deine Schlüssel neu ein.';

  @override
  String get keysShareNeedsPassphrase =>
      'Wähle zuerst eine Sync-Passphrase unter Schlüssel auf deinen Geräten.';

  @override
  String get settingsAlarmDefaults => 'Wecker-Standards';

  @override
  String get settingsPlacesTime => 'Orte & Zeit';

  @override
  String get settingsLook => 'Aussehen, Sprache & Zitate';

  @override
  String get settingsAbout => 'About';

  @override
  String get defaultForNewAlarms => 'Standard für neue Wecker';

  @override
  String get preview => 'Preview';

  @override
  String atClock(String time) {
    return 'at $time';
  }

  @override
  String get connectACalendar => 'Kalender verbinden';

  @override
  String get newFromReadyMade => 'Aus einer Vorlage';

  @override
  String get newFromReadyMadeHint =>
      'Sonnenaufgang, Sonnenuntergang und andere Wecker, die schon für dich eingerichtet sind';

  @override
  String get calendarSourcesIntro =>
      'Quando? kann vor und nach Terminen in deinen Kalendern klingeln. Wähle, woher sie kommen.';

  @override
  String get deviceCalendarsHeading => 'AUF DIESEM GERÄT';

  @override
  String get deviceCalendarsTitle => 'Kalender-App dieses Geräts';

  @override
  String get deviceCalendarsHint =>
      'Alle Konten darauf: Google, Samsung, Outlook, iCloud und Kalender, die nur hier liegen.';

  @override
  String get googleCalendarHeading => 'GOOGLE KALENDER';

  @override
  String get googleCalendarSignIn =>
      'Melde dich mit Google an, um deine Kalender direkt von Google zu lesen, auch wenn dein Google-Konto nicht auf diesem Gerät ist.';

  @override
  String googleCalendarSignedIn(String email) {
    return 'Angemeldet als $email';
  }

  @override
  String get googleCalendarSignOut => 'Abmelden';

  @override
  String get googleCalendarNotHere =>
      'Die Google-Anmeldung gibt es auf diesem Gerät noch nicht. Füge dein Google-Konto in den Geräteeinstellungen hinzu (Kalender › Accounts), dann erscheinen seine Kalender unter diesem Gerät.';

  @override
  String get googleCalendarUnreachable =>
      'Google Kalender ist gerade nicht erreichbar. Wecker, die schon daraus gestellt sind, klingeln trotzdem.';

  @override
  String get googleCalendarTwiceHint =>
      'Kalender desselben Google-Kontos, die dieses Gerät schon zeigt, sind zuerst aus, damit nichts doppelt klingelt.';

  @override
  String get timersTitle => 'Timer';

  @override
  String get timerStopwatch => 'Stoppuhr';

  @override
  String get timerCountdown => 'Timer';

  @override
  String get timerSequence => 'Fertig';

  @override
  String get timerStopwatchSub => 'Hochzählen, mit Runden';

  @override
  String get timerCountdownSub => 'Runterzählen, klingelt bei null';

  @override
  String get timerSequenceSub => 'Gesprochener Start und Marken';

  @override
  String get timerStart => 'Start';

  @override
  String get timerPause => 'Pause';

  @override
  String get timerResume => 'Fortsetzen';

  @override
  String get timerReset => 'Zurücksetzen';

  @override
  String get timerLap => 'Runde';

  @override
  String get timerTimesUp => 'Zeit ist um';

  @override
  String get timerSetTime => 'Zeit einstellen';

  @override
  String get timerMinutes => 'Minuten';

  @override
  String get timerSeconds => 'Sekunden';

  @override
  String get seqOnYourMarks => 'Auf die Plätze';

  @override
  String get seqGetSet => 'Fertig';

  @override
  String get seqGo => 'Los!';

  @override
  String get seqFinish => 'Zeit!';

  @override
  String get seqReady => 'Bereit';

  @override
  String get seqSettings => 'Einstellungen';

  @override
  String get seqStartCalls => 'Ansagen vor dem Start';

  @override
  String get seqStartCallsHelp => 'Werden vor „Los“ laut gesprochen, vom Start aus rückwärts gezählt.';

  @override
  String seqCallBefore(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n Sekunden vorher',
      one: '1 Sekunde vorher',
    );
    return '$_temp0';
  }

  @override
  String get seqAddCall => 'Ansage hinzufügen';

  @override
  String get seqCallText => 'Was gesagt wird';

  @override
  String get seqGoText => 'Beim Start sagen';

  @override
  String get seqFinishText => 'Am Ende sagen';

  @override
  String get seqLength => 'Dauer';

  @override
  String get seqNoLimit => 'Kein Limit';

  @override
  String get seqSayEvery => 'Zeit ansagen alle';

  @override
  String get seqOff => 'Aus';

  @override
  String seqEverySeconds(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: '$n Sekunden', one: '1 Sekunde');
    return '$_temp0';
  }

  @override
  String seqEveryMinutes(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: '$n Minuten', one: '1 Minute');
    return '$_temp0';
  }

  @override
  String get seqFinalCount => 'Die letzten herunterzählen';

  @override
  String get seqMarks => 'Deine Marken';

  @override
  String get seqAddMark => 'Marke hinzufügen';

  @override
  String seqMarkAt(String time) {
    return 'Bei $time';
  }

  @override
  String get seqSpeak => 'Laut sprechen';

  @override
  String get seqBeeps => 'Signaltöne und Vibration';

  @override
  String get seqSayRemaining => 'Restzeit ansagen, nicht vergangene Zeit';

  @override
  String get seqPresets => 'Voreinstellungen';

  @override
  String get seqPresetRace => 'Rennstart';

  @override
  String get seqPresetSprint => '30-s-Belastung';

  @override
  String get seqPresetRound => '1-Minuten-Runde';

  @override
  String get seqHintNoLimit => 'Nach „Los“ zählt es hoch, bis du es stoppst.';

  @override
  String get seqHintLength => 'Nach „Los“ zählt es bis null herunter.';

  @override
  String get seqWords => 'Wörter';

  @override
  String get homeEdit => 'Arrange home';

  @override
  String get homeEditHint =>
      'Ziehe am Griff, um eine Karte zu verschieben, einzuklappen oder ihre Größe zu ändern.';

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
  String get homeBlockSky => 'SONNE, MOND UND WETTER';

  @override
  String get homeBlockQuick => 'QUICK ALARMS';

  @override
  String get homeBlockShabbat => 'SCHABBAT UND FEIERTAGE';

  @override
  String get homePlaceTitle => 'Stadt für den Himmel';

  @override
  String nextAlarmLine(String title, String time) {
    return 'Nächster Wecker · $title $time';
  }

  @override
  String get showAllAlarms => 'Alle Tage anzeigen';

  @override
  String get noAlarmsThatDay => 'An diesem Tag klingelt nichts';

  @override
  String get homeClockSize => 'Uhr auf dem Startbildschirm';

  @override
  String get sizeSmall => 'Klein';

  @override
  String get sizeMedium => 'Mittel';

  @override
  String get sizeLarge => 'Groß';

  @override
  String get homeLayout => 'Startseiten-Layout';

  @override
  String get homeLayoutClassic => 'Klassisch';

  @override
  String get homeLayoutCards => 'Karten';

  @override
  String get homeCardsHint =>
      'Ziehe eine Karte, um sie zu verschieben. Ziehe Rand oder Ecke, um die Größe zu ändern, oder wähle eine Größe.';

  @override
  String get homeAddCard => 'Karte hinzufügen';

  @override
  String get homeOnHome => 'Auf der Startseite';

  @override
  String get homeRemoveCard => 'Entfernen';

  @override
  String get cardNext => 'Nächster Wecker';

  @override
  String get cardClock => 'Uhr und Datum';

  @override
  String get cardSky => 'Sonne, Mond und Wetter';

  @override
  String get cardMoon => 'Mond';

  @override
  String get cardWeather => 'Wetter';

  @override
  String get cardSkyLiving => 'Living sky';

  @override
  String get cardSkyBand => 'Horizon band';

  @override
  String get cardSkyRing => 'Day ring';

  @override
  String get cardSkyTimeline => 'Timeline';

  @override
  String get cardAlarms => 'Deine Wecker';

  @override
  String get cardQuick => 'Schnellwecker';

  @override
  String get cardTools => 'Stoppuhr, Countdown und Achtung, fertig';

  @override
  String get cardWorld => 'Weltuhren';

  @override
  String get cardWeek => 'Diese Woche';

  @override
  String get cardShabbat => 'Schabbat und Feiertage';

  @override
  String get ringAtEventReminders => 'Zu den eigenen Erinnerungen des Termins klingeln';

  @override
  String get ringAtEventRemindersHint =>
      'Die Erinnerungen aus deiner Kalender-App klingeln hier als laute Wecker, mit dem Ton dieses Weckers.';

  @override
  String get atEventReminders => 'zu den Erinnerungen des Termins';

  @override
  String get everyEventReminderLoud => 'Bei den Erinnerungen jedes Termins laut klingeln';

  @override
  String get loudNotificationsHeading => 'LAUTE KALENDER-BENACHRICHTIGUNGEN';

  @override
  String get loudNotificationsTitle => 'Kalender-Benachrichtigungen laut machen';

  @override
  String get loudNotificationsHint =>
      'Zeigt eine Kalender-App eine Erinnerung, klingelt Quando? sie als Wecker, auch wenn das Handy lautlos ist.';

  @override
  String get loudNotificationsDisclosureTitle => 'Quando? Kalender-Benachrichtigungen lesen lassen?';

  @override
  String get loudNotificationsDisclosure =>
      'Um deine Kalender-Erinnerungen laut klingeln zu lassen, braucht Quando? Zugriff auf Benachrichtigungen. Es sieht nur Benachrichtigungen der Kalender-Apps an, die du auswählst, liest Titel und Text auf diesem Handy, um sie beim Wecker anzuzeigen, und speichert oder sendet sie nie. Du kannst das jederzeit ausschalten.';

  @override
  String get loudNotificationsAgree => 'Zustimmen und weiter';

  @override
  String get loudNotificationsNoAccess =>
      'Benachrichtigungszugriff ist aus. Schalte Quando? in der Liste ein, die sich öffnet.';

  @override
  String get loudNotificationsAllow => 'Erlauben';

  @override
  String get loudNotificationsNoApps => 'Keine unterstützte Kalender-App auf diesem Handy gefunden.';

  @override
  String get loudNotificationsTwiceNote =>
      'Termine, die schon einen Quando?-Kalenderwecker haben, klingeln nur einmal.';

  @override
  String get loudNotificationsShabbatNote => 'Still an Schabbat und Feiertagen.';

  @override
  String get busyMode => 'Beschäftigt-Modus';

  @override
  String get busyModeSubtitle => 'Nicht stören und Auto-Antworten, wenn du beschäftigt bist';

  @override
  String get busyIntro =>
      'Während du beschäftigt bist, kann Quando? das Handy stummschalten und Nachrichten für dich beantworten. Wecker klingeln weiter.';

  @override
  String get busyIosFocus =>
      'Auf iPhone und iPad können Apps keinen Fokus einschalten und keine Nachrichten beantworten. Erstelle in der Kurzbefehle-App eine Automation „Wenn Quando? geöffnet wird“ oder zu einer Uhrzeit, die einen Fokus einschaltet, und stelle dort Auto-Antworten ein.';

  @override
  String get busyWhileHeading => 'WÄHREND DU BESCHÄFTIGT BIST';

  @override
  String get busyDnd => 'Nicht stören';

  @override
  String get busyDndHint =>
      'Nur Priorität: Anrufe und Nachrichten bleiben still, Wecker klingeln. Danach wieder normal.';

  @override
  String get busyDndNoAccess => 'Quando? darf „Nicht stören“ noch nicht ändern.';

  @override
  String get busyReplies => 'Nachrichten beantworten';

  @override
  String get busyRepliesHint =>
      'Einmal pro Person, mit deinem Text, über die Antworten-Taste der App. Nur Android.';

  @override
  String get busyRepliesDisclosureTitle => 'Quando? Nachrichten beantworten lassen?';

  @override
  String get busyRepliesDisclosure =>
      'Um für dich zu antworten, braucht Quando? Zugriff auf Benachrichtigungen. Nur während du beschäftigt bist, sieht es Nachrichten-Benachrichtigungen der gewählten Apps an, liest den Namen des Absenders auf diesem Handy und schickt deinen Text einmal über die Antworten-Taste der App. Nachrichten werden nie gespeichert oder anderswohin gesendet. Gruppen werden übersprungen, außer du erlaubst sie.';

  @override
  String get busyReplyText => 'Deine Antwort';

  @override
  String busyReplyTextHint(String until) {
    return '$until wird zur Uhrzeit, zu der der Modus endet.';
  }

  @override
  String busyReplyDefault(String until) {
    return 'Ich bin gerade beschäftigt und antworte nach $until.';
  }

  @override
  String get busyGroups => 'Auch in Gruppen antworten';

  @override
  String get busyGroupsHint => 'Aus: Gruppen bekommen nie eine Antwort.';

  @override
  String get busyRepliesOnShabbat => 'Auch an Schabbat und Feiertagen antworten';

  @override
  String get busyAskRabbi =>
      'Standardmäßig aus. Frag deinen Rabbiner, bevor du das für Schabbat einschaltest.';

  @override
  String get busyWhenHeading => 'WANN DU BESCHÄFTIGT BIST';

  @override
  String get busyWhenHint =>
      'Schalte „Beschäftigt während dieser Termine“ bei einem Kalenderwecker ein oder „Beschäftigt nach dem Klingeln“ bei einem Wecker.';

  @override
  String get busyDuringLock => 'Beschäftigt, solange der Sperrmodus an ist';

  @override
  String get busyNoneComing => 'Nichts Beschäftigtes in den nächsten 7 Tagen.';

  @override
  String get busyDuringEvents => 'Beschäftigt während dieser Termine';

  @override
  String get busyDuringEventsHint => 'Beschäftigt-Modus vom Beginn bis zum Ende jedes Termins.';

  @override
  String get busySettings => 'Einstellungen Beschäftigt-Modus';

  @override
  String get busyAfterRing => 'Beschäftigt nach dem Klingeln';

  @override
  String get busyAfterRingHint =>
      'Nicht stören und Auto-Antworten für eine Weile, z. B. Training oder Nickerchen.';

  @override
  String get shareCard => 'Teile deinen Morgen';

  @override
  String get shareCardSubtitle => 'Himmel und Zitat von heute oder dein Foto, für Stories und Status';

  @override
  String get shareAppMissing => 'Diese App ist nicht auf dem Handy.';

  @override
  String get shareAsIs => 'So teilen, wie es ist';

  @override
  String get shareTapQuote => 'Tippe auf das Zitat für ein anderes.';

  @override
  String get shareStory => 'Story';

  @override
  String get shareSquare => 'Quadrat';

  @override
  String get shareYourWords => 'Deine eigenen Worte (optional)';

  @override
  String get shareYourWordsHint => 'Statt des heutigen Zitats';

  @override
  String get shareYourPhoto => 'Dein Foto';

  @override
  String get shareOtherPhoto => 'Anderes Foto';

  @override
  String get shareSkyBack => 'Lieber der Himmel von heute';

  @override
  String get shareYourVideo => 'Dein Video';

  @override
  String get shareInstagramStory => 'Instagram Stories';

  @override
  String get shareWhatsApp => 'WhatsApp: Status oder Chat';

  @override
  String get shareMore => 'Weitere Apps';

  @override
  String get shareYouPost =>
      'Quando? öffnet die App mit deiner Karte. Du wählst, wohin, und tippst selbst auf Posten.';

  @override
  String get shareAndroidFirst => 'Teilen kommt bald auf iPhone und iPad.';

  @override
  String songSaved(String name) {
    return '„$name“ als Weckton gespeichert';
  }

  @override
  String get shareToQuando => 'Teile einen Song mit Quando?';

  @override
  String get shareToQuandoHint =>
      'Tippe in YouTube, YouTube Music, Spotify, SoundCloud oder Apple Music auf Teilen und dann auf Quando?. Es wird zum Weckton, der in seiner App spielt.';

  @override
  String get askOption => 'Sagen oder tippen';

  @override
  String get askOptionHint => '„Morgen um 6“, „30 Min. vor Sonnenaufgang“';

  @override
  String get askHint => 'z. B. weck mich werktags 30 Min. vor Sonnenaufgang';

  @override
  String get askListening => 'Ich höre zu…';

  @override
  String get askNotUnderstood =>
      'Ich habe keine Uhrzeit gefunden. Versuche „7 Uhr werktags“ oder „in 20 Minuten“.';

  @override
  String askAnswerFromCalendar(String name) {
    return 'Aus deinem Kalender „$name“';
  }

  @override
  String get askAnswerBuiltIn => 'Quando?s eigene Zeiten für deine Stadt';

  @override
  String get askNoAnswer => 'Dafür ist noch keine Zeit gefunden.';

  @override
  String get askNoSpeech => 'Sprache ist auf diesem Gerät nicht verfügbar. Du kannst tippen.';

  @override
  String get askShabbatOff => 'Schalte Schabbat in den Einstellungen ein, damit Schabbat-Zeiten klingeln.';

  @override
  String askSaved(String what) {
    return 'Gespeichert: $what';
  }

  @override
  String get askMic => 'Sprechen';

  @override
  String get askMorning => 'Morgens';

  @override
  String get askEvening => 'Abends';

  @override
  String get askUnsure => 'Vielleicht habe ich etwas übersehen. Bitte vor dem Speichern prüfen.';

  @override
  String get askTeach => 'Bring mir das bei';

  @override
  String askTaught(String phrase, String time) {
    return 'Verstanden: „$phrase“ heißt jetzt $time.';
  }

  @override
  String get askSkipAction => 'Überspringen';

  @override
  String get askNoMatch => 'Kein Wecker passt dazu.';

  @override
  String askTurnedOff(String what) {
    return 'Ausgeschaltet: $what';
  }

  @override
  String askSkipped(String what) {
    return 'Übersprungen: $what';
  }

  @override
  String askEventPlan(String offset, String event) {
    return '$offset „$event“ in deinem Kalender';
  }

  @override
  String askEventNoCalendar(String event) {
    return 'Verbinde einen Kalender, damit Quando? „$event“ findet.';
  }

  @override
  String askSnoozeAll(int minutes) {
    return 'Schlummern: $minutes Min., für diesen Wecker';
  }

  @override
  String askWakeWith(String sound) {
    return 'Weckt dich mit $sound';
  }

  @override
  String get askReadAs => 'Gelesen als';

  @override
  String get askHelpTitle => 'Hilf mit, Sprachwecker zu verbessern';

  @override
  String get askHelpBody =>
      'Sendet anonym, was du sagst oder tippst und was du damit gemacht hast. Ohne Konto oder Geräte-ID.';

  @override
  String get askHelpPromptTitle => 'Quando? helfen, dich zu verstehen?';

  @override
  String askHelpPromptBody(String sentence) {
    return 'Wir würden senden, was du sagst oder tippst, etwa „$sentence“, und ob du es gespeichert hast. Anonym: kein Name, Konto oder Geräte-ID. Du kannst es jederzeit ausschalten.';
  }

  @override
  String get askHelpYes => 'Ja, helfen';

  @override
  String get askHelpNo => 'Nein danke';

  @override
  String get askQuoteTranslation =>
      'Das Leben ist nicht das, was man gelebt hat, sondern das, woran man sich erinnert, und wie man sich erinnert, um davon zu erzählen.';

  @override
  String get askHelpQuote => '';

  @override
  String get quickSetups => 'Schnell einrichten';

  @override
  String get qsMorningTitle => 'Ein Morgen, der klappt';

  @override
  String get qsStartTitle => 'Keinen Start verpassen';

  @override
  String get qsStretchTitle => 'In Etappen arbeiten';

  @override
  String get qsWillChange => 'Das ändert sich';

  @override
  String get qsAlreadyOn => 'Schon aktiv. Nichts zu ändern.';

  @override
  String get qsApply => 'Anwenden';

  @override
  String get qsDone => 'Fertig';

  @override
  String get qsUndo => 'Rückgängig';

  @override
  String get qsSnoozeTimes => 'Erlaubte Schlummern';

  @override
  String get qsSnoozeMinutes => 'Schlummer-Minuten';

  @override
  String get qsFiveLeft => 'Noch 5 Minuten';

  @override
  String get syncHeading => 'Wenn sich der Kalender ändert';

  @override
  String get syncLive => 'Dem Kalender folgen';

  @override
  String get syncLiveHint =>
      'Neue Termine bekommen Wecker. Verschobene Termine nehmen ihre Wecker mit. Gelöschte Termine verlieren sie.';

  @override
  String get syncKeepFirst => 'Behalten, wie zuerst gesehen';

  @override
  String get syncKeepFirstHint =>
      'Neue Termine bekommen weiter Wecker. Ein gestellter Wecker bleibt aber, auch wenn der Termin verschoben oder gelöscht wird.';

  @override
  String get syncSnapshot => 'Nur Termine, die es jetzt gibt';

  @override
  String get syncSnapshotHint =>
      'Nur die Termine, die beim Speichern im Kalender stehen, so wie sie jetzt sind. Später kommt nichts Neues dazu.';

  @override
  String get syncHelpButton => 'So funktioniert\'s';

  @override
  String get syncHelpTitle => 'So folgen Wecker deinem Kalender';

  @override
  String get syncHelpIntro =>
      'Diese Regel sucht weiter nach Terminen, die zu deiner Suche passen. Du wählst, was passiert, wenn sich dein Kalender ändert.';

  @override
  String get syncHelpExampleLive =>
      'Beispiel: eine Regel für „Zahnarzt“. Der Zahnarzt verlegt den Termin von Dienstag auf Mittwoch, und dein Wecker zieht mit auf Mittwoch. Wird der Termin abgesagt, fällt sein Wecker weg.';

  @override
  String get syncHelpExampleKeepFirst =>
      'Gleiche Regel: Der Termin wandert auf Mittwoch, dein Wecker bleibt aber am Dienstag, wie Quando? ihn zuerst sah. Ein neuer Termin nächsten Monat bekommt trotzdem seinen Wecker.';

  @override
  String get syncHelpExampleSnapshot =>
      'Gleiche Regel: Du bekommst Wecker für die Termine, die heute im Kalender stehen, und sie bleiben so. Ein Termin, der nächsten Monat dazukommt, bekommt keinen Wecker.';

  @override
  String get syncHelpTip => 'Unsicher? Lass „Dem Kalender folgen“.';

  @override
  String get syncHelpWhenTitle => 'Wann bemerkt Quando? Änderungen?';

  @override
  String get syncHelpWhenOpen =>
      'Wenn Quando? offen ist: in Sekunden. Hier angemeldeter Google Kalender wird alle 2 Minuten geprüft.';

  @override
  String get syncHelpWhenClosed =>
      'Wenn Quando? geschlossen ist: beim nächsten Öffnen. Bis dahin klingeln gestellte Wecker zu ihren bisherigen Zeiten.';

  @override
  String get syncHelpWhenClosedApple =>
      'iPhone und iPad lassen Apps den Kalender nicht im Hintergrund beobachten, darum übernimmt Quando? Änderungen beim Öffnen.';

  @override
  String get tapMiddleToStop => 'Mitte antippen zum Stoppen';

  @override
  String get uiSimple => 'Einfach';

  @override
  String get uiEverything => 'Alles';

  @override
  String get themeTitle => 'Design';

  @override
  String get themeAuto => 'Automatisch';

  @override
  String get themeDark => 'Dunkel';

  @override
  String get themeLight => 'Hell';

  @override
  String get firstRunTitle => 'Wie viel möchtest du sehen?';

  @override
  String get firstRunSimpleHint => 'Wecker und das Wichtigste';

  @override
  String get firstRunEverythingHint => 'Kalender, Schabbat, Timer, Wetter und mehr';

  @override
  String get firstRunEverythingHintPlain => 'Kalender, Timer, Wetter und mehr';

  @override
  String get firstRunLoseTrack => 'Ich verliere die Zeit aus den Augen';

  @override
  String missedAsk(String time) {
    return 'Hat $time geklingelt?';
  }

  @override
  String get missedYes => 'Ja';

  @override
  String get missedNo => 'Nein';

  @override
  String get againUntilDone => 'Wieder, bis erledigt';

  @override
  String get firstRunChangeLater => 'Das kannst du jederzeit in den Einstellungen ändern.';

  @override
  String get continueLabel => 'Weiter';

  @override
  String get everyAlarm => 'Jeder Wecker';

  @override
  String get wakeMeWith => 'Wecken mit';

  @override
  String get ringOrMusic => 'Klingeln oder Musik';

  @override
  String get ringsForRow => 'Klingelt für';

  @override
  String gentleBeforeValue(int minutes) {
    return '$minutes Min. vorher';
  }

  @override
  String get quandoSounds => 'Quando?-Klänge';

  @override
  String get aSongApps => 'Ein Lied (Spotify, YouTube…)';

  @override
  String get myRecording => 'Meine Aufnahme';

  @override
  String get useForNewAlarms => 'Für neue Wecker verwenden';

  @override
  String get iWillLabel => 'Wenn es klingelt, werde ich…';

  @override
  String get foldVolume => 'Lautstärke und Ein-/Ausblenden';

  @override
  String get foldSnoozeStop => 'Schlummern und Stopp';

  @override
  String get foldExtras => 'Kalender und Extras';

  @override
  String get groupAlarms => 'Wecker';

  @override
  String get groupCalendarShabbat => 'Kalender und Schabbat';

  @override
  String get groupLookQuotes => 'Aussehen und Zitate';

  @override
  String get groupConnectionsSync => 'Verbindungen und Sync';

  @override
  String qsSummary(int count, int on) {
    return '$count Setups · $on an';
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
  String get weatherRemindersTitle => 'Wetter-Erinnerungen';

  @override
  String get weatherRemindersSubtitle => 'Klingelt vor Regen, Gewitter oder Schnee';

  @override
  String get weatherIntro =>
      'Erhalte Erinnerungen vor Regen, Gewitter oder Schnee, so viele du willst. Quando? liest die Vorhersage und stellt sie auf deinem Telefon ein.';

  @override
  String get weatherBackgroundNote => 'Außerdem prüft es die Vorhersage alle paar Stunden im Hintergrund.';

  @override
  String get weatherOpenNote =>
      'Es liest die Vorhersage, wenn du die App öffnest, und kann bei geschlossener App nicht prüfen.';

  @override
  String get weatherNoPlace =>
      'Wähle zuerst auf dem Startbildschirm deinen Ort, damit es eine Vorhersage zu lesen gibt.';

  @override
  String get weatherWhichHeading => 'Welches Wetter';

  @override
  String get weatherWhenHeading => 'Wann';

  @override
  String get weatherAnytime => 'Zu jeder Tageszeit';

  @override
  String get weatherAnytimeHint => 'Bevor das Wetter kommt, egal was du gerade tust.';

  @override
  String get weatherTied => 'Vor meinen Weckern und Kalendertermine';

  @override
  String get weatherTiedHint =>
      'Wenn die Vorhersage dieses Wetter rund um einen Wecker oder Termin zeigt, erinnere mich vorher, zum Beispiel vor dem Weg zur Arbeit.';

  @override
  String get weatherRemindersHeading => 'Erinnerungen';

  @override
  String weatherLeadMinutes(int n) {
    return '$n Min. vorher';
  }

  @override
  String weatherLeadHours(int n) {
    return '$n Std. vorher';
  }

  @override
  String get weatherAlarmOption => 'Wecker';

  @override
  String get weatherSoftOption => 'Leise';

  @override
  String get weatherRemove => 'Entfernen';

  @override
  String get weatherAddReminder => 'Erinnerung hinzufügen';

  @override
  String get weatherQuietHeading => 'Ruhezeit';

  @override
  String get weatherQuietSwitch => 'Ruhezeit';

  @override
  String get weatherQuietHint =>
      'In dieser Zeit klingelt keine Erinnerung. Fällt eine hinein, wartet sie bis zum Ende, sofern das Wetter dann noch nicht da ist.';

  @override
  String get weatherQuietFrom => 'Von';

  @override
  String get weatherQuietTo => 'Bis';

  @override
  String get weatherComingUp => 'Demnächst';

  @override
  String get weatherNothingComing => 'Nichts in der Vorhersage für die nächsten zwei Tage.';

  @override
  String weatherRingsAt(String when) {
    return 'Klingelt $when';
  }

  @override
  String get weatherShabbatNote => 'Wetter-Erinnerungen schweigen an Schabbat und Feiertagen.';

  @override
  String get weatherTitleRain => 'Regenvorhersage';

  @override
  String get weatherTitleThunder => 'Gewittervorhersage';

  @override
  String get weatherTitleSnow => 'Schneevorhersage';

  @override
  String get weatherTitleFog => 'Nebelvorhersage';

  @override
  String weatherBodyAny(String time) {
    return 'Gegen $time';
  }

  @override
  String weatherBodyTied(String event, String time) {
    return '$event · gegen $time';
  }

  @override
  String get alarmPriority => 'Priorität';

  @override
  String get alarmPriorityQuiet => 'Leise';

  @override
  String get alarmPriorityQuietHint => 'Stille Benachrichtigung';

  @override
  String get alarmPriorityNormal => 'Normal';

  @override
  String get alarmPriorityNormalHint => 'Benachrichtigung mit Ton';

  @override
  String get alarmPriorityLoud => 'Laut';

  @override
  String get alarmPriorityLoudHint => 'Vollbild-Alarm, auch bei Nicht stören';

  @override
  String get alarmPriorityEverywhere => 'Überall';

  @override
  String get alarmPriorityEverywhereHint => 'Handy und Bluetooth zusammen';

  @override
  String get alarmPriorityCritical => 'Kritisch';

  @override
  String get alarmPriorityCriticalHint => 'Klingelt, bis du ihn stoppst';

  @override
  String get testShabbatReminders => 'Schabbat-Erinnerungen testen';

  @override
  String get testShabbatSet =>
      'Test-Erinnerungen gesetzt. Die erste klingelt in 1 Minute; du kannst das Handy sperren.';

  @override
  String get testShabbatNone => 'Noch keine Schabbat-Erinnerungen geplant.';
}
