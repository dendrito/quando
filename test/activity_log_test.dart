import 'package:flutter_test/flutter_test.dart';
import 'package:quando/features/beta/activity_log.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  test('keeps the newest lines and cuts them into parts', () async {
    SharedPreferences.setMockInitialValues({});
    ActivityLog.init(await SharedPreferences.getInstance());
    ActivityLog.reset();
    for (var i = 0; i < 400; i++) {
      ActivityLog.add('line $i');
    }
    expect(ActivityLog.lines.length, 300);
    expect(ActivityLog.lines.last, endsWith('line 399'));
    final parts = ActivityLog.chunks(size: 200, maxParts: 2);
    expect(parts.length, 2);
    expect(parts.first, contains('line 399'));
  });
}
