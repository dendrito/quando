import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../app/providers.dart';
import '../../../app/theme.dart';
import '../../../core/util/local_time.dart';
import '../domain/jewish_times.dart';
import '../domain/zemanim.dart';
import '../../../app/widgets/readable_width.dart';
import 'zemanim_text.dart';

import 'package:quando/l10n/l10n.dart';

/// Today's zemanim for the Shabbat place: past times dimmed, the next one
/// in amber. Tap a time for one line on what it means.
class ZemanimScreen extends ConsumerStatefulWidget {
  const ZemanimScreen({super.key});

  @override
  ConsumerState<ZemanimScreen> createState() => _ZemanimScreenState();
}

class _ZemanimScreenState extends ConsumerState<ZemanimScreen> {
  ZemanKind? _open;
  int _dayOffset = 0;

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    final place = ref.watch(placeProvider);
    final opinions = ref.watch(zemanimOpinionsProvider);
    final nightfall = ref.watch(havdalahProvider);
    final now = ref.watch(clockProvider)();
    final today = inZone(now, place.timeZone);
    final day = DateTime(today.year, today.month, today.day + _dayOffset);
    final times = zemanimFor(place, day, opinions, nightfall: nightfall);
    final next = times.where((z) => z.at != null && z.at!.isAfter(now)).firstOrNull;
    final hebrew = l10n.localeName == 'he';

    return Scaffold(
      appBar: AppBar(
        title: Text(zemanimTitle),
        actions: [
          IconButton(
            key: const ValueKey('zemanim-tradition'),
            tooltip: tradition,
            icon: const Icon(Icons.tune),
            onPressed: () => showModalBottomSheet<void>(
              context: context,
              showDragHandle: true,
              isScrollControlled: true,
              builder: (_) => const TraditionSheet(),
            ),
          ),
        ],
      ),
      body: ListView(
        padding: readablePadding(context, const EdgeInsets.fromLTRB(20, 4, 20, 40)),
        children: [
          Row(
            children: [
              IconButton(icon: const Icon(Icons.chevron_left), onPressed: () => setState(() => _dayOffset--)),
              Expanded(
                child: Column(
                  children: [
                    Text(dayLabel(day), style: text.titleMedium),
                    Text(
                      '${place.name} · ${havdalahShort(nightfall)}',
                      style: text.bodySmall?.copyWith(color: DuskColors.faint),
                      textAlign: TextAlign.center,
                    ),
                  ],
                ),
              ),
              IconButton(
                icon: const Icon(Icons.chevron_right),
                onPressed: () => setState(() => _dayOffset++),
              ),
            ],
          ),
          const SizedBox(height: 8),
          for (final z in times) ...[
            _ZemanRow(
              name: hebrew ? zemanHebrew(z.kind) : zemanName(z.kind),
              second: hebrew ? zemanName(z.kind) : zemanHebrew(z.kind),
              time: z.at == null ? '—' : hhmm(inZone(z.at!, place.timeZone)),
              caption: _open == z.kind ? zemanCaption(z.kind) : null,
              past: z.at != null && !z.at!.isAfter(now),
              next: identical(z, next),
              onTap: () => setState(() => _open = _open == z.kind ? null : z.kind),
            ),
            if (z != times.last) const Divider(height: 1, color: DuskColors.line),
          ],
        ],
      ),
    );
  }
}

class _ZemanRow extends StatelessWidget {
  const _ZemanRow({
    required this.name,
    required this.second,
    required this.time,
    required this.caption,
    required this.past,
    required this.next,
    required this.onTap,
  });

  final String name, second, time;
  final String? caption;
  final bool past, next;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    final color = next
        ? DuskColors.amber
        : past
        ? DuskColors.faint.withValues(alpha: .6)
        : DuskColors.text;
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 12),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(name, style: text.titleMedium?.copyWith(color: color)),
                  Text(
                    second,
                    style: text.bodySmall?.copyWith(color: past && !next ? color : DuskColors.muted),
                  ),
                  if (caption != null)
                    Padding(
                      padding: const EdgeInsets.only(top: 4),
                      child: Text(caption!, style: text.bodySmall?.copyWith(color: DuskColors.blush)),
                    ),
                ],
              ),
            ),
            if (next)
              const Padding(
                padding: EdgeInsets.only(top: 6, right: 8),
                child: Icon(Icons.circle, size: 7, color: DuskColors.amber),
              ),
            Text(time, style: text.titleLarge?.copyWith(color: color, fontSize: 22)),
          ],
        ),
      ),
    );
  }
}

/// The person's own tradition: dawn, talit, Shema & Tefila, nightfall.
class TraditionSheet extends ConsumerWidget {
  const TraditionSheet({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final text = Theme.of(context).textTheme;
    final o = ref.watch(zemanimOpinionsProvider);
    final set = ref.read(zemanimOpinionsProvider.notifier).set;
    final nightfall = ref.watch(havdalahProvider);

    Widget choice<T>(String heading, T value, Map<T, String> options, ValueChanged<T> onChanged) => Padding(
      padding: const EdgeInsets.only(bottom: 14),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(heading, style: text.labelSmall),
          const SizedBox(height: 6),
          SizedBox(
            width: double.infinity,
            child: SegmentedButton<T>(
              showSelectedIcon: false,
              segments: [for (final e in options.entries) ButtonSegment(value: e.key, label: Text(e.value))],
              selected: {value},
              onSelectionChanged: (v) => onChanged(v.first),
            ),
          ),
        ],
      ),
    );

    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(20, 0, 20, 20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            choice(dawnHeading, o.dawn, {DawnOpinion.deg16: '16.1°', DawnOpinion.min72: minutes72}, (v) {
              set(o.copyWith(dawn: v));
            }),
            choice(talitHeading, o.talit, {TalitOpinion.deg11_5: '11.5°', TalitOpinion.deg10_2: '10.2°'}, (
              v,
            ) {
              set(o.copyWith(talit: v));
            }),
            choice(dayHeading, o.day, {DayCount.gra: 'GRA', DayCount.mga: 'Magen Avraham'}, (v) {
              set(o.copyWith(day: v));
            }),
            choice(nightfallHeading, nightfall, {
              for (final h in HavdalahOpinion.values) h: havdalahShort(h).split(' · ').first,
            }, (v) => ref.read(havdalahProvider.notifier).set(v)),
          ],
        ),
      ),
    );
  }
}
