import 'package:cron/cron.dart';
import 'package:test/test.dart';

import 'package:cron/src/constraint_parser.dart';

void main() {
  group('Constraints', () {
    test('parse fixed constraint', () {
      expect(parseConstraint('12,25'), [12, 25]);
    });

    test('parse star constraint', () {
      expect(parseConstraint('*/14'), [0, 14, 28, 42, 56, 70, 84, 98]);
    });

    test('parse interval constraint', () {
      expect(parseConstraint('1-12/2'), [1, 3, 5, 7, 9, 11]);
    });

    test('range with step includes the upper bound when it falls on a step',
        () {
      expect(parseConstraint('0-10/5'), [0, 5, 10]);
      expect(parseConstraint('1-10/3'), [1, 4, 7, 10]);
      expect(parseConstraint('1-3/2'), [1, 3]);
      expect(parseConstraint('5-5/2'), [5]);
    });

    test('parse unsupported format', () {
      expect(
        () => parseConstraint('unsupported_format'),
        throwsA(isA<ScheduleParseException>()),
      );
    });
  });

  group('Schedule.parse', () {
    test('5 parts', () {
      final schedule = Schedule.parse('1 13 */2 3-6 *');
      expect(schedule.seconds, isNull);
      expect(schedule.minutes, [1]);
      expect(schedule.hours, [13]);
      expect(schedule.days,
          [2, 4, 6, 8, 10, 12, 14, 16, 18, 20, 22, 24, 26, 28, 30]);
      expect(schedule.months, [3, 4, 5, 6]);
      expect(schedule.weekdays, [7, 1, 2, 3, 4, 5, 6]);
    });

    test('5 parts with extra space: 0,1 0 * * * ', () {
      final schedule = Schedule.parse('0,1 0 * * * ');
      expect(schedule.seconds, isNull);
      expect(schedule.minutes, [0, 1]);
      expect(schedule.hours, [0]);
      expect(schedule.days, List.generate(31, (i) => i + 1));
      expect(schedule.months, List.generate(12, (i) => i + 1));
      expect(schedule.weekdays, [7, 1, 2, 3, 4, 5, 6]);
    });

    test('6 parts', () {
      final schedule = Schedule.parse('1,30-31 1 13 */2 3-6 2,4');
      expect(schedule.seconds, [1, 30, 31]);
      expect(schedule.minutes, [1]);
      expect(schedule.hours, [13]);
      expect(schedule.days,
          [2, 4, 6, 8, 10, 12, 14, 16, 18, 20, 22, 24, 26, 28, 30]);
      expect(schedule.months, [3, 4, 5, 6]);
      expect(schedule.weekdays, [2, 4]);
    });
  });
}
