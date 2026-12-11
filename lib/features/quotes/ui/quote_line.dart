import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../app/providers.dart';
import '../../../core/util/local_time.dart';
import '../domain/quote.dart';

import '../../../app/edition.dart';

import 'package:quando/l10n/l10n.dart';

/// The line under the next alarm: a quote about time and who said it.
///
/// One quote per part of the day (see [pickQuote]); a tap shows another.
/// With no sources picked it shows the tagline when nothing is set, and
/// nothing otherwise.
class QuoteLine extends ConsumerStatefulWidget {
  const QuoteLine({super.key, required this.now, required this.idle, this.color, this.oneLine = false});

  final DateTime now;
  final bool idle;
  final Color? color;

  /// The quote and who said it on a single line, cut with … if it is long.
  final bool oneLine;

  @override
  ConsumerState<QuoteLine> createState() => _QuoteLineState();
}

class _QuoteLineState extends ConsumerState<QuoteLine> {
  int _skip = 0;
  String _slotKey = '';

  /// Shows the whole quote and who said it; the arrow shows another.
  void _open(Quote first) {
    var shown = first;
    showModalBottomSheet<void>(
      context: context,
      showDragHandle: true,
      isScrollControlled: true,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setSheet) {
          final text = Theme.of(ctx).textTheme;
          return SafeArea(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(24, 0, 24, 24),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(shown.text, style: text.titleLarge?.copyWith(fontStyle: FontStyle.italic)),
                  const SizedBox(height: 8),
                  Text('— ${shown.by}', style: text.bodyMedium),
                  Align(
                    alignment: AlignmentDirectional.centerEnd,
                    child: IconButton(
                      icon: const Icon(Icons.arrow_forward),
                      onPressed: () {
                        setState(() => _skip++);
                        final local = inZone(widget.now, ref.read(homeZoneProvider));
                        final n = pickQuote(
                          quotes: ref.read(quotesProvider),
                          sources: ref.read(quoteSourcesProvider),
                          occasions: ref.read(quoteOccasionsProvider),
                          places: ref.read(quotePlacesProvider),
                          local: local,
                          idle: widget.idle,
                          skip: _skip,
                        );
                        if (n != null) setSheet(() => shown = n);
                      },
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    final local = inZone(widget.now, ref.watch(homeZoneProvider));
    final slotKey = '${local.year}-${local.month}-${local.day}-${slotOf(local).name}';
    if (slotKey != _slotKey) {
      _slotKey = slotKey;
      _skip = 0;
    }
    final today = [
      if (!kodesh)
        for (final e in ref.watch(calendarProvider.select((c) => c.events)))
          if (inZone(e.at, ref.read(homeZoneProvider)) case final d
              when d.year == local.year && d.month == local.month && d.day == local.day)
            e.title,
    ];
    final q = pickQuote(
      quotes: ref.watch(quotesProvider),
      sources: ref.watch(quoteSourcesProvider),
      occasions: ref.watch(quoteOccasionsProvider),
      places: ref.watch(quotePlacesProvider),
      local: local,
      eventTitles: today,
      idle: widget.idle,
      skip: _skip,
    );
    final color = widget.color ?? const Color(0xFFF7DCD0);
    if (q == null) {
      return widget.idle
          ? Text(
              l10n.tagline,
              maxLines: widget.oneLine ? 1 : null,
              overflow: widget.oneLine ? TextOverflow.ellipsis : null,
              style: text.bodyLarge?.copyWith(color: color),
            )
          : const SizedBox.shrink();
    }
    final switcher = AnimatedSwitcher(
      duration: const Duration(milliseconds: 400),
      child: widget.oneLine
          ? Text(
              '${q.text} — ${q.by}',
              key: ValueKey(q.text),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: text.bodyMedium?.copyWith(color: color, fontStyle: FontStyle.italic),
            )
          : Column(
              key: ValueKey(q.text),
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  q.text,
                  style: text.bodyLarge?.copyWith(color: color, fontStyle: FontStyle.italic),
                ),
                const SizedBox(height: 2),
                Text('— ${q.by}', style: text.bodySmall?.copyWith(color: color.withValues(alpha: 0.75))),
              ],
            ),
    );
    // One line is shorter than a finger: keep the tap target 48 high.
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: () => _open(q),
      child: widget.oneLine
          ? ConstrainedBox(
              constraints: const BoxConstraints(minHeight: 48),
              child: Align(alignment: AlignmentDirectional.centerStart, child: switcher),
            )
          : switcher,
    );
  }
}
