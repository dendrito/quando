import 'package:flutter_test/flutter_test.dart';
import 'package:quando/app/providers.dart';
import 'package:quando/features/events/domain/event.dart';

AnchorEvent _e(String id, EventKind k, DateTime at) =>
    AnchorEvent(id: id, kind: k, title: id, alias: id, at: at, source: 'jewish');

void main() {
  final start = _e('jewish.fast.start.2026-12-21', EventKind.fastStart, DateTime.utc(2026, 12, 21, 5));
  final end = _e('jewish.fast.end.2026-12-21', EventKind.fastEnd, DateTime.utc(2026, 12, 21, 16));

  test('shows the end from dawn until nightfall only', () {
    expect(fastInProgress([start, end], DateTime.utc(2026, 12, 21, 4)), isNull);
    expect(fastInProgress([start, end], DateTime.utc(2026, 12, 21, 9)), end);
    expect(fastInProgress([start, end], DateTime.utc(2026, 12, 21, 17)), isNull);
  });
}
