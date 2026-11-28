import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../app/providers.dart';
import '../../../core/util/format.dart';
import '../../../core/util/platform.dart';
import '../../alarms/data/permissions.dart';

import 'package:quando/l10n/l10n.dart';

/// Rings the next Shabbat reminders now, one after another, exactly as they
/// will ring (same sound, voice, priority and no-snooze rules): the first in
/// a minute, so the phone can be locked. They are test copies, so the real
/// ones stay as they are.
Future<void> testShabbatReminders(BuildContext context, WidgetRef ref) async {
  final messenger = ScaffoldMessenger.of(context);
  if (!supportsLocalAlarms) {
    messenger.showSnackBar(SnackBar(content: Text(l10n.testOnlyOnPhone)));
    return;
  }
  // The next one of each Shabbat reminder (candle lighting, Havdalah...).
  final seen = <String>{};
  final next = [
    for (final a in ref.read(planProvider))
      if (a.eventId.startsWith('jewish.') && !a.ruleId.startsWith('gentle.') && seen.add(a.ruleId)) a,
  ]..sort((a, b) => a.at.compareTo(b.at));
  if (next.isEmpty) {
    messenger.showSnackBar(SnackBar(content: Text(l10n.testShabbatNone)));
    return;
  }
  await ensureAlarmPermissions();
  final payloadFor = ref.read(payloadForProvider);
  final registrar = ref.read(registrarProvider);
  var at = DateTime.now().add(const Duration(minutes: 1));
  for (final a in next.take(8)) {
    final p = payloadFor(a);
    await registrar.set(stableId('shabbat-test|${a.id}|${at.millisecondsSinceEpoch}'), at, p.asPreview());
    at = at.add(Duration(seconds: p.ringSeconds + 30));
  }
  messenger
    ..hideCurrentSnackBar()
    ..showSnackBar(SnackBar(content: Text(l10n.testShabbatSet)));
}
