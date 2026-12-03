import 'package:quando/l10n/l10n.dart';

import '../domain/jewish_times.dart';
import '../domain/zemanim.dart';

/// Words for the Zemanim screen. Only Matai? and Meu Quando? show it, so it
/// speaks English, Portuguese and Hebrew; other languages read English.
/// The names themselves stay transliterated, as they are said in shul.
String _lang() => switch (l10n.localeName) {
  'pt' => 'pt',
  'he' => 'he',
  _ => 'en',
};

String _t(Map<String, String> m) => m[_lang()] ?? m['en']!;

String zemanName(ZemanKind k) => switch (k) {
  ZemanKind.alot => "Alot Ha'Shaḥar",
  ZemanKind.talit => 'Talet & Tefillin',
  ZemanKind.sunrise => _t({'en': "Sunrise (Ha'Netz)", 'pt': "Nascer do sol (Ha'Netz)", 'he': 'הנץ החמה'}),
  ZemanKind.shema => 'Sof Zeman Shema',
  ZemanKind.tefila => 'Sof Zeman Tefila',
  ZemanKind.midday => _t({'en': 'Midday', 'pt': 'Meio-dia', 'he': 'חצות'}),
  ZemanKind.minhaGedola => 'Minḥa Gedola',
  ZemanKind.plag => "Pelag Ha'Minḥa",
  ZemanKind.sunset => _t({'en': 'Sunset', 'pt': 'Pôr do sol', 'he': 'שקיעה'}),
  ZemanKind.tzet => "Tzet Ha'Kokhavim",
  ZemanKind.midnight => _t({'en': 'Midnight', 'pt': 'Meia-noite', 'he': 'חצות הלילה'}),
};

String zemanHebrew(ZemanKind k) => switch (k) {
  ZemanKind.alot => 'עלות השחר',
  ZemanKind.talit => 'טלית ותפילין',
  ZemanKind.sunrise => 'הנץ החמה',
  ZemanKind.shema => 'סוף זמן קריאת שמע',
  ZemanKind.tefila => 'סוף זמן תפילה',
  ZemanKind.midday => 'חצות',
  ZemanKind.minhaGedola => 'מנחה גדולה',
  ZemanKind.plag => 'פלג המנחה',
  ZemanKind.sunset => 'שקיעה',
  ZemanKind.tzet => 'צאת הכוכבים',
  ZemanKind.midnight => 'חצות הלילה',
};

/// One short line on what the time means. Shown when the row is tapped.
String zemanCaption(ZemanKind k) => switch (k) {
  ZemanKind.alot => _t({
    'en': 'First light. The day begins.',
    'pt': 'Primeira luz. O dia começa.',
    'he': 'האור הראשון. היום מתחיל.',
  }),
  ZemanKind.talit => _t({
    'en': 'Earliest time for talet and tefillin.',
    'pt': 'Mais cedo para talit e tefilin.',
    'he': 'הזמן המוקדם לטלית ותפילין.',
  }),
  ZemanKind.sunrise => _t({
    'en': 'Best time for the Amida.',
    'pt': 'Melhor hora para a Amidá.',
    'he': 'הזמן המובחר לתפילת עמידה.',
  }),
  ZemanKind.shema => _t({
    'en': 'Last time for the morning Shema.',
    'pt': 'Último horário do Shemá da manhã.',
    'he': 'הזמן האחרון לקריאת שמע של שחרית.',
  }),
  ZemanKind.tefila => _t({
    'en': 'Last time for Shaḥarit.',
    'pt': 'Último horário para Shaharit.',
    'he': 'הזמן האחרון לתפילת שחרית.',
  }),
  ZemanKind.midday => _t({
    'en': 'The sun at its highest.',
    'pt': 'O sol no ponto mais alto.',
    'he': 'השמש בשיא גובהה.',
  }),
  ZemanKind.minhaGedola => _t({
    'en': 'Earliest time for Minḥa.',
    'pt': 'Mais cedo para Minhá.',
    'he': 'הזמן המוקדם לתפילת מנחה.',
  }),
  ZemanKind.plag => _t({
    'en': 'Earliest time for Arvit and early Shabbat.',
    'pt': 'Mais cedo para Arvit e Shabat antecipado.',
    'he': 'הזמן המוקדם לערבית ולקבלת שבת מוקדמת.',
  }),
  ZemanKind.sunset => _t({
    'en': 'Last time for Minḥa.',
    'pt': 'Último horário para Minhá.',
    'he': 'הזמן האחרון לתפילת מנחה.',
  }),
  ZemanKind.tzet => _t({
    'en': 'Stars out. Night, and the next day, begin.',
    'pt': 'Saem as estrelas. Começa a noite e o novo dia.',
    'he': 'יציאת הכוכבים. הלילה והיום הבא מתחילים.',
  }),
  ZemanKind.midnight => _t({
    'en': 'Middle of the night. Tikkun Ḥatzot.',
    'pt': 'Meio da noite. Ticun Hatsot.',
    'he': 'אמצע הלילה. תיקון חצות.',
  }),
};

String get zemanimTitle => _t({'en': 'Zemanim', 'pt': 'Zemanim', 'he': 'זמנים'});
String get tradition => _t({'en': 'Tradition', 'pt': 'Tradição', 'he': 'מנהג'});
String get dawnHeading => _t({'en': 'Dawn', 'pt': 'Alvorada', 'he': 'עלות השחר'});
String get talitHeading => _t({'en': 'Talet & Tefillin', 'pt': 'Talit e tefilin', 'he': 'טלית ותפילין'});
String get dayHeading => _t({'en': 'Shema & Tefila', 'pt': 'Shemá e Tefilá', 'he': 'ק״ש ותפילה'});
String get nightfallHeading => _t({'en': 'Nightfall', 'pt': 'Anoitecer', 'he': 'צאת הכוכבים'});
String get minutes72 => _t({'en': '72 min', 'pt': '72 min', 'he': '72 דק׳'});

/// Short names for the end-of-Shabbat choice, as shown next to the times.
String havdalahShort(HavdalahOpinion h) => switch (h) {
  HavdalahOpinion.sephardiLondon => 'S&P London · 7°+5',
  HavdalahOpinion.geonim => 'Hebcal · 8.5°',
  HavdalahOpinion.rabbeinuTam => 'Rabbeinu Tam · 72',
};
