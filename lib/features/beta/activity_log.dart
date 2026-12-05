import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// A short diary of what the alarms did on this phone: what was planned, with
/// which sound, and what rang, stopped or snoozed. It stays on the phone until
/// the tester taps "Send alarm log" in Settings.
class ActivityLog {
  static const _key = 'activity.log';
  static const _max = 300;
  static SharedPreferences? _p;
  static List<String> _lines = [];

  static void init(SharedPreferences prefs) {
    _p = prefs;
    _lines = prefs.getStringList(_key) ?? [];
  }

  static List<String> get lines => List.unmodifiable(_lines);

  static void add(String text, [DateTime? now]) {
    final p = _p;
    if (p == null) return;
    final t = (now ?? DateTime.now())
        .toIso8601String()
        .substring(5, 19)
        .replaceFirst('T', ' ');
    _lines.add('$t $text');
    if (_lines.length > _max) _lines = _lines.sublist(_lines.length - _max);
    p.setStringList(_key, _lines).ignore();
  }

  /// The newest lines first cut into pieces the beta dashboard accepts.
  static List<String> chunks({int size = 1800, int maxParts = 5}) {
    final out = <String>[];
    var cur = StringBuffer();
    for (final l in _lines.reversed) {
      if (cur.length + l.length + 1 > size && cur.isNotEmpty) {
        out.add(cur.toString());
        cur = StringBuffer();
        if (out.length == maxParts) return out;
      }
      cur.writeln(l.length > size ? l.substring(0, size) : l);
    }
    if (cur.isNotEmpty) out.add(cur.toString());
    return out;
  }

  @visibleForTesting
  static void reset() => _lines = [];
}
