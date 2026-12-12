import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../app/providers.dart';
import '../../../app/theme.dart';
import '../../../app/widgets/fold.dart';
import '../../../app/widgets/tiles.dart';
import '../../../l10n/l10n.dart';
import '../../../core/util/local_time.dart';
import '../../events/domain/event.dart';
import '../../rules/domain/alarm_rule.dart';
import 'city_picker.dart';

class PreparationControls extends ConsumerWidget {
  const PreparationControls({super.key, this.detailed = false, this.showActions = true, this.folded = false});
  final bool detailed;
  final bool showActions;

  /// On Home: the preparation reminders sit in one fold, with no captions.
  final bool folded;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final rules = ref.watch(rulesProvider);
    final hidden = ref.read(rulesProvider.notifier).hidden;
    final prep = rules.where(
      (r) =>
          r.appliesTo.contains(EventKind.holyDayStart) &&
          r.offsets().any((d) => d.isNegative) &&
          !hidden.contains(r.id),
    );
    final havdalahRule = rules.where((r) => r.id == 'preset.havdalah' && !hidden.contains(r.id)).firstOrNull;
    // Chanukah, Purim and the fasts show only when they are close.
    final near = detailed ? ref.watch(nearFestivalsProvider) : const <EventKind>{};
    final chanukahRule = near.contains(EventKind.chanukahLights)
        ? rules.where((r) => r.id == 'preset.chanukah' && !hidden.contains(r.id)).firstOrNull
        : null;
    final purimRule = near.contains(EventKind.purim)
        ? rules.where((r) => r.id == 'preset.purim' && !hidden.contains(r.id)).firstOrNull
        : null;
    final fastRules = near.contains(EventKind.fastStart) || near.contains(EventKind.fastEnd)
        ? [
            for (final r in rules)
              if ((r.id == 'preset.fastStart' || r.id == 'preset.fastEnd') && !hidden.contains(r.id)) r,
          ]
        : <AlarmRule>[];
    const seasonal = {'preset.chanukah', 'preset.purim', 'preset.fastStart', 'preset.fastEnd'};
    final place = ref.watch(placeProvider);
    final lock = ref.watch(lockSettingsProvider);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        ListTile(
          contentPadding: EdgeInsets.zero,
          leading: Icon(Icons.place_outlined, color: DuskColors.amber),
          title: Text(timesInLabel(place.name, place.timeZone)),
          subtitle: folded ? null : Text(l10n.changeCity),
          onTap: () => pickShabbatPlace(context),
        ),
        if (folded)
          Fold(
            night: true,
            title: l10n.beforeShabbat,
            count: prep.length,
            children: [
              for (final rule in prep)
                RuleTile(
                  title: rule.name,
                  subtitle: timesLabel(rule.offsets()),
                  on: rule.enabled,
                  onTap: () => context.push('/preset/${rule.id}'),
                  onToggle: (v) => ref.read(rulesProvider.notifier).toggle(rule.id, v),
                ),
            ],
          )
        else
          Material(
            color: DuskColors.surface,
            borderRadius: BorderRadius.circular(24),
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Text(l10n.beforeShabbat, style: Theme.of(context).textTheme.titleLarge),
                  if (showActions) const PreparationActions(),
                  for (final rule in prep) ...[
                    RuleTile(
                      title: rule.name,
                      subtitle: timesLabel(rule.offsets()),
                      on: rule.enabled,
                      onTap: () => context.push('/preset/${rule.id}'),
                      onToggle: (v) => ref.read(rulesProvider.notifier).toggle(rule.id, v),
                    ),
                    Align(
                      alignment: AlignmentDirectional.centerEnd,
                      child: TextButton.icon(
                        onPressed: () => context.push('/preset/${rule.id}'),
                        icon: const Icon(Icons.tune),
                        label: Text(l10n.timesAndSound),
                      ),
                    ),
                  ],
                ],
              ),
            ),
          ),
        const SizedBox(height: 12),
        if (detailed && havdalahRule != null) ...[
          _RuleCard(heading: l10n.havdalah, rules: [havdalahRule]),
          const SizedBox(height: 12),
        ],
        if (detailed && chanukahRule != null) ...[
          _RuleCard(heading: l10n.chanukahLights, rules: [chanukahRule]),
          const SizedBox(height: 12),
        ],
        if (purimRule != null) ...[
          _RuleCard(heading: l10n.purim, rules: [purimRule]),
          const SizedBox(height: 12),
        ],
        if (fastRules.isNotEmpty) ...[
          _RuleCard(heading: l10n.fastDays, rules: fastRules),
          const SizedBox(height: 12),
        ],
        if (detailed) ...[
          Text(l10n.duringAfterShabbat, style: Theme.of(context).textTheme.titleLarge),
          SwitchListTile(
            contentPadding: EdgeInsets.zero,
            title: Text(l10n.lockForShabbat),
            value: lock.shabbat,
            onChanged: (v) => ref.read(lockSettingsProvider.notifier).update((s) => s.copyWith(shabbat: v)),
          ),
          SwitchListTile(
            contentPadding: EdgeInsets.zero,
            title: Text(l10n.shabbat),
            value: ref.watch(shabbatAlarmsProvider),
            onChanged: (v) => ref.read(shabbatAlarmsProvider.notifier).set(v),
          ),
          SwitchListTile(
            contentPadding: EdgeInsets.zero,
            title: Text(l10n.festivalAlarms),
            value: ref.watch(festivalAlarmsProvider),
            onChanged: (v) => ref.read(festivalAlarmsProvider.notifier).set(v),
          ),
          for (final rule in rules.where(
            (r) =>
                !prep.any((p) => p.id == r.id) &&
                !hidden.contains(r.id) &&
                r.id != havdalahRule?.id &&
                r.id != chanukahRule?.id &&
                !seasonal.contains(r.id),
          ))
            RuleTile(
              title: rule.name,
              subtitle: timesLabel(rule.offsets()),
              on: rule.enabled,
              onTap: () => context.push('/preset/${rule.id}'),
              onToggle: (v) => ref.read(rulesProvider.notifier).toggle(rule.id, v),
            ),
        ] else
          TextButton.icon(
            onPressed: () => context.push('/shabbat'),
            icon: const Icon(Icons.tune),
            label: Text(l10n.shabbatControls),
          ),
      ],
    );
  }
}

/// Always visible near the home tabs, before the larger Shabbat times card.
class PreparationActions extends ConsumerWidget {
  const PreparationActions({super.key});
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final settings = ref.watch(preparationProvider);
    final now = ref.watch(clockProvider)();
    final period = ref.watch(nextPeriodProvider);
    final skipped = settings.skipUntil?.isAfter(now) ?? false;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        SwitchListTile(
          contentPadding: EdgeInsets.zero,
          title: Text(l10n.preparationReminders),
          subtitle: Text(l10n.beforeShabbat),
          value: settings.enabled,
          onChanged: (v) => ref.read(preparationProvider.notifier).setEnabled(v),
        ),
        if (!settings.enabled) Text(l10n.preparationOff),
        if (skipped) Text(l10n.preparationSkipped),
        Align(
          alignment: AlignmentDirectional.centerEnd,
          child: TextButton.icon(
            onPressed: period == null
                ? null
                : () => ref.read(preparationProvider.notifier).skipUntil(skipped ? null : period.end),
            icon: const Icon(Icons.event_busy_outlined),
            label: Text(skipped ? l10n.restoreThisWeek : l10n.skipThisWeek),
          ),
        ),
      ],
    );
  }
}

/// Preset alarms on their own card: heading, then each one's switch, times and sound.
class _RuleCard extends ConsumerWidget {
  const _RuleCard({required this.heading, required this.rules});
  final String heading;
  final List<AlarmRule> rules;

  @override
  Widget build(BuildContext context, WidgetRef ref) => Material(
    color: DuskColors.surface,
    borderRadius: BorderRadius.circular(24),
    child: Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(heading, style: Theme.of(context).textTheme.titleLarge),
          for (final rule in rules) ...[
            RuleTile(
              title: rule.name,
              subtitle: timesLabel(rule.offsets()),
              on: rule.enabled,
              onTap: () => context.push('/preset/${rule.id}'),
              onToggle: (v) => ref.read(rulesProvider.notifier).toggle(rule.id, v),
            ),
            Align(
              alignment: AlignmentDirectional.centerEnd,
              child: TextButton.icon(
                onPressed: () => context.push('/preset/${rule.id}'),
                icon: const Icon(Icons.tune),
                label: Text(l10n.timesAndSound),
              ),
            ),
          ],
        ],
      ),
    ),
  );
}
