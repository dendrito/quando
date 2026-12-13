import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../app/edition.dart';
import '../../../app/providers.dart';
import '../../../app/theme.dart';
import '../../../core/util/format.dart';
import '../../../core/util/local_time.dart';
import '../domain/user_alarm.dart';
import '../../rules/ui/delivery_tile.dart';
import '../../integrations/ui/smart_home_tile.dart';
import '../../timezones/ui/zone_picker.dart';
import 'group_picker.dart';
import 'ring_length_picker.dart';
import '../../ringing/ring_style.dart';
import '../../ringing/ui/alarm_extras.dart';
import '../../settings/domain/ui_level.dart';
import '../../../app/widgets/fold.dart';
import 'wake_me_with.dart';
import '../../../core/scheduler/scheduler.dart';
import '../../../app/widgets/readable_width.dart';

import 'package:quando/l10n/l10n.dart';

/// Add or edit one everyday alarm. [id] is 'new' for a new alarm.
class EditAlarmScreen extends ConsumerStatefulWidget {
  const EditAlarmScreen({super.key, required this.id});

  final String id;

  @override
  ConsumerState<EditAlarmScreen> createState() => _EditAlarmScreenState();
}

class _EditAlarmScreenState extends ConsumerState<EditAlarmScreen> {
  late UserAlarm _alarm;
  late final TextEditingController _label;
  late final TextEditingController _iWill;
  late final bool _isNew;

  @override
  void initState() {
    super.initState();
    final existing = ref.read(userAlarmsProvider).where((a) => a.id == widget.id);
    _isNew = existing.isEmpty;
    _alarm = _isNew
        ? UserAlarm(
            id: DateTime.now().microsecondsSinceEpoch.toRadixString(36),
            hour: 7,
            minute: 0,
            // "Use for new alarms" from the Gentle wake menu.
            style: RingStyle(gentleMinutes: ref.read(alarmOptionsProvider).gentleMinutes),
          )
        : existing.first;
    _label = TextEditingController(text: _alarm.label);
    _iWill = TextEditingController(text: _alarm.iWill);
  }

  @override
  void dispose() {
    _label.dispose();
    _iWill.dispose();
    super.dispose();
  }

  Future<void> _pickTime() async {
    final t = await showTimePicker(
      context: context,
      initialTime: TimeOfDay(hour: _alarm.hour, minute: _alarm.minute),
      builder: (context, child) =>
          MediaQuery(data: MediaQuery.of(context).copyWith(alwaysUse24HourFormat: true), child: child!),
    );
    if (t != null) setState(() => _alarm = _alarm.copyWith(hour: t.hour, minute: t.minute));
  }

  /// When an alarm set in another zone rings on your clock.
  DateTime _ringsLocally() {
    final home = ref.read(homeZoneProvider);
    final at = UserAlarm.nextAt(_alarm.hour, _alarm.minute, ref.read(clockProvider)(), _alarm.zone ?? home);
    return inZone(at, home);
  }

  Future<void> _pickZone() async {
    final home = ref.read(homeZoneProvider);
    final choice = await showModalBottomSheet<String>(
      context: context,
      showDragHandle: true,
      builder: (context) => SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ListTile(
              leading: const Icon(Icons.home_outlined),
              title: Text(l10n.yourTimeCity(cityOf(home))),
              onTap: () => Navigator.pop(context, 'home'),
            ),
            for (final z in ref.read(timeZonesProvider).clocks)
              ListTile(
                leading: const Icon(Icons.public),
                title: Text(l10n.cityTime(cityOf(z))),
                onTap: () => Navigator.pop(context, z),
              ),
            ListTile(
              leading: const Icon(Icons.search),
              title: Text(l10n.anotherCity),
              onTap: () => Navigator.pop(context, 'pick'),
            ),
          ],
        ),
      ),
    );
    if (choice == null || !mounted) return;
    if (choice == 'home') return setState(() => _alarm = _alarm.copyWith(homeZone: true));
    final z = choice == 'pick' ? await pickZone(context, home: home) : choice;
    if (z != null) setState(() => _alarm = _alarm.copyWith(zone: z));
  }

  /// Rings this alarm, exactly as set, in 5 seconds.
  Future<void> _preview() async {
    final a = _alarm.copyWith(label: _label.text.trim(), iWill: _iWill.text.trim());
    final at = DateTime.now().toUtc().add(const Duration(seconds: 5));
    final payload = ref
        .read(payloadForProvider)(
          ScheduledAlarm(
            id: 0,
            at: at,
            title: a.title,
            body: a.repeatLabel,
            ringDuration: Duration(seconds: a.ringSeconds ?? ref.read(alarmOptionsProvider).ringSeconds),
            ruleId: 'user.${a.id}',
            eventId: 'user.${a.id}',
            offset: Duration.zero,
            soundId: a.delivery.resolveSound(a.soundId),
            delivery: a.delivery,
            style: a.style,
            iWill: a.iWill,
          ),
        )
        .asPreview();
    await ref.read(registrarProvider).set(stableId('preview|${at.millisecondsSinceEpoch}'), at, payload);
    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(l10n.ringingIn5)));
    }
  }

  void _save() {
    ref
        .read(userAlarmsProvider.notifier)
        .save(_alarm.copyWith(label: _label.text.trim(), iWill: _iWill.text.trim(), enabled: true));
    final next = _alarm.repeats
        ? null
        : UserAlarm.nextAt(
            _alarm.hour,
            _alarm.minute,
            ref.read(clockProvider)(),
            _alarm.zone ?? ref.read(homeZoneProvider),
          );
    final messenger = ScaffoldMessenger.of(context);
    Navigator.of(context).pop();
    messenger.showSnackBar(
      SnackBar(content: Text(next == null ? l10n.alarmSaved : l10n.alarmSetFor(_until(next)))),
    );
  }

  String _until(DateTime at) {
    final d = at.difference(ref.read(clockProvider)());
    final h = d.inHours;
    final m = d.inMinutes % 60;
    return h == 0 ? l10n.minutesShort(m) : l10n.hoursMinutesShort(h, m);
  }

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    final defaultRing = ref.watch(alarmOptionsProvider).ringSeconds;
    final ring = _alarm.ringSeconds ?? defaultRing;
    final letters = [for (var d = 1; d <= 7; d++) weekdayNarrow(d)];
    final simple = ref.watch(uiLevelProvider) == UiLevel.simple;

    return Scaffold(
      appBar: AppBar(
        title: Text(_isNew ? l10n.newAlarm : l10n.editAlarm),
        backgroundColor: Colors.transparent,
        actions: [
          TextButton(onPressed: _save, child: Text(l10n.saveCaps)),
          PopupMenuButton<String>(
            tooltip: l10n.more,
            onSelected: (v) {
              switch (v) {
                case 'preview':
                  _preview();
                case 'copy':
                  // A copy of the alarm as it is on screen, opened for editing.
                  final copy = UserAlarm.fromJson({
                    ..._alarm.toJson(),
                    'id': DateTime.now().microsecondsSinceEpoch.toRadixString(36),
                  });
                  ref.read(userAlarmsProvider.notifier).save(copy);
                  context.pushReplacement('/alarm/${copy.id}');
                case 'delete':
                  ref.read(userAlarmsProvider.notifier).delete(_alarm.id);
                  Navigator.of(context).pop();
              }
            },
            itemBuilder: (context) => [
              PopupMenuItem(
                value: 'preview',
                child: ListTile(leading: const Icon(Icons.play_arrow_outlined), title: Text(l10n.preview)),
              ),
              if (!_isNew)
                PopupMenuItem(
                  value: 'copy',
                  child: ListTile(leading: const Icon(Icons.copy), title: Text(l10n.duplicate)),
                ),
              if (!_isNew)
                PopupMenuItem(
                  value: 'delete',
                  child: ListTile(leading: const Icon(Icons.delete_outline), title: Text(l10n.delete)),
                ),
            ],
          ),
        ],
      ),
      body: ListView(
        padding: readablePadding(context, const EdgeInsets.symmetric(horizontal: 24, vertical: 8)),
        children: [
          Center(
            child: TextButton(
              onPressed: _pickTime,
              child: Text(
                hhmm(DateTime(2000, 1, 1, _alarm.hour, _alarm.minute)),
                style: text.displayLarge?.copyWith(color: QuandoColors.amber),
              ),
            ),
          ),
          const SizedBox(height: 16),
          if (!simple)
            Center(
              child: TextButton.icon(
                icon: const Icon(Icons.public, size: 18),
                label: Text(
                  _alarm.zone == null
                      ? l10n.yourTimeCity(cityOf(ref.watch(homeZoneProvider)))
                      : l10n.cityTimeForYou(cityOf(_alarm.zone!), hhmm(_ringsLocally())),
                ),
                onPressed: _pickZone,
              ),
            ),
          const SizedBox(height: 8),
          Text(l10n.repeatHeading(_alarm.repeatLabel.toUpperCase()), style: text.labelSmall),
          const SizedBox(height: 8),
          Row(
            children: [
              for (var d = 1; d <= 7; d++)
                _DayChip(
                  letter: letters[d - 1],
                  name: weekdayLong(d),
                  selected: _alarm.days.contains(d),
                  onTap: () => setState(() {
                    final days = {..._alarm.days};
                    days.contains(d) ? days.remove(d) : days.add(d);
                    _alarm = _alarm.copyWith(days: days);
                  }),
                ),
            ],
          ),
          const SizedBox(height: 24),
          TextField(
            controller: _label,
            textCapitalization: TextCapitalization.sentences,
            decoration: InputDecoration(labelText: l10n.labelField),
          ),
          const SizedBox(height: 12),
          TextField(
            key: const Key('iWill'),
            controller: _iWill,
            textCapitalization: TextCapitalization.sentences,
            decoration: InputDecoration(labelText: l10n.iWillLabel),
          ),
          const SizedBox(height: 20),
          WakeMeWith(
            soundId: _alarm.delivery.resolveSound(_alarm.soundId),
            ringSeconds: ring,
            gentleMinutes: _alarm.style.gentleMinutes,
            onSound: (id) => setState(
              () => _alarm = _alarm.copyWith(
                delivery: _alarm.delivery.copyWith(soundId: id, useDefaultSound: false),
              ),
            ),
            onRing: (s) => setState(() => _alarm = _alarm.copyWith(ringSeconds: s)),
            untilDone: _alarm.style.snooze?.isUntilDone ?? false,
            onUntilDone: (v) => setState(
              () => _alarm = _alarm.copyWith(
                style: v
                    ? _alarm.style.copyWith(snooze: SnoozePlan.untilDone)
                    : _alarm.style.copyWith(defaultSnooze: true),
              ),
            ),
            onGentle: (m) =>
                setState(() => _alarm = _alarm.copyWith(style: _alarm.style.copyWith(gentleMinutes: m))),
          ),
          if (!simple) ...[
            const SizedBox(height: 12),
            Fold(
              title: l10n.foldVolume,
              children: [
                AlarmExtras(
                  part: ExtrasPart.volume,
                  value: _alarm.style,
                  onChanged: (s) => setState(() => _alarm = _alarm.copyWith(style: s)),
                ),
                const SizedBox(height: 16),
                Text(
                  l10n.ringsForHeading(formatSpan(Duration(seconds: ring)).toUpperCase()),
                  style: text.labelSmall,
                ),
                const SizedBox(height: 8),
                RingLengthPicker(
                  seconds: ring,
                  onChanged: (s) => setState(() => _alarm = _alarm.copyWith(ringSeconds: s)),
                ),
                if (_alarm.ringSeconds != null)
                  Align(
                    alignment: AlignmentDirectional.centerStart,
                    child: TextButton(
                      onPressed: () => setState(() => _alarm = _alarm.copyWith(clearRingSeconds: true)),
                      child: Text(l10n.useDefault(formatSpan(Duration(seconds: defaultRing)))),
                    ),
                  ),
              ],
            ),
            Fold(
              title: l10n.foldSnoozeStop,
              children: [
                AlarmExtras(
                  part: ExtrasPart.snoozeStop,
                  value: _alarm.style,
                  onChanged: (s) => setState(() => _alarm = _alarm.copyWith(style: s)),
                ),
              ],
            ),
            Fold(
              title: l10n.foldExtras,
              children: [
                ListTile(
                  contentPadding: EdgeInsets.zero,
                  leading: const Icon(Icons.folder_outlined),
                  title: Text(l10n.group),
                  subtitle: Text(_alarm.group.isEmpty ? l10n.noGroup : _alarm.group),
                  trailing: const Icon(Icons.chevron_right),
                  onTap: () async {
                    final g = await pickGroup(
                      context,
                      groups: ref.read(userAlarmsProvider.notifier).groups,
                      current: _alarm.group,
                    );
                    if (g != null) setState(() => _alarm = _alarm.copyWith(group: g));
                  },
                ),
                DeliveryTile(
                  title: 'Pushover',
                  value: _alarm.delivery,
                  ruleSound: _alarm.soundId,
                  showSoundPicker: false,
                  onChanged: (d) => setState(() => _alarm = _alarm.copyWith(delivery: d)),
                ),
                SmartHomeTile(
                  value: _alarm.delivery,
                  onChanged: (d) => setState(() => _alarm = _alarm.copyWith(delivery: d)),
                ),
                AlarmExtras(
                  part: ExtrasPart.extras,
                  value: _alarm.style,
                  onChanged: (s) => setState(() => _alarm = _alarm.copyWith(style: s)),
                ),
                if (!kodesh)
                  ListTile(
                    contentPadding: EdgeInsets.zero,
                    leading: Icon(Icons.do_not_disturb_on_outlined, color: QuandoColors.amber),
                    title: Text(l10n.busyAfterRing),
                    subtitle: Text(l10n.busyAfterRingHint, style: text.bodySmall),
                    trailing: ConstrainedBox(
                      constraints: const BoxConstraints(maxWidth: 96),
                      child: DropdownButton<int>(
                        isExpanded: true,
                        value: _busyChoices.contains(_alarm.busyMinutes) ? _alarm.busyMinutes : 0,
                        items: [
                          for (final m in _busyChoices)
                            DropdownMenuItem(
                              value: m,
                              child: Text(m == 0 ? l10n.offLower : formatSpan(Duration(minutes: m))),
                            ),
                        ],
                        onChanged: (m) => setState(() => _alarm = _alarm.copyWith(busyMinutes: m ?? 0)),
                      ),
                    ),
                  ),
                if (!kodesh && _alarm.busyMinutes > 0)
                  Align(
                    alignment: AlignmentDirectional.centerStart,
                    child: TextButton(onPressed: () => context.push('/busy'), child: Text(l10n.busySettings)),
                  ),
              ],
            ),
          ],
          const SizedBox(height: 24),
        ],
      ),
    );
  }

  static const _busyChoices = [0, 30, 60, 90, 120, 180, 240];
}

class _DayChip extends StatelessWidget {
  const _DayChip({required this.letter, required this.name, required this.selected, required this.onTap});

  final String letter;
  final String name;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    // A 48 high hit area, as wide as the row allows; the circle stays 44.
    return Expanded(
      child: Semantics(
        button: true,
        selected: selected,
        label: name,
        excludeSemantics: true,
        child: InkWell(
          customBorder: const StadiumBorder(),
          onTap: onTap,
          child: SizedBox(
            height: 48,
            child: Center(
              child: Container(
                width: 44,
                height: 44,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: selected ? QuandoColors.amber : QuandoColors.surface,
                ),
                child: Text(
                  letter,
                  style: TextStyle(
                    color: selected ? QuandoColors.ground : QuandoColors.text,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
