import 'package:cron/cron.dart';
import 'package:test/test.dart';

void main() {
  test('a range without two numbers is rejected', () {
    for (final value in ['a-b', 'a-5', 'mon-fri']) {
      expect(
        () => Schedule.parse('$value * * * *'),
        throwsA(isA<ScheduleParseException>()),
        reason: value,
      );
    }
  });
}
