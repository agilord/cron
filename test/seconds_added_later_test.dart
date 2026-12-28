import 'package:cron/cron.dart';
import 'package:fake_async/fake_async.dart';
import 'package:test/test.dart';

void main() {
  test('a schedule with seconds added later does not wait for the minute', () {
    fakeAsync((async) {
      final cron = Cron();
      var count = 0;

      cron.schedule(Schedule.parse('0 12 * * *'), () {});
      cron.schedule(Schedule.parse('* * * * * *'), () => count++);
      async.elapse(Duration(seconds: 10));

      expect(count, 10);
    }, initialTime: DateTime(2000, 1, 1));
  });
}
