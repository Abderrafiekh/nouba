import 'package:intl/intl.dart';
import 'package:timezone/data/latest.dart' as tzdata;
import 'package:timezone/timezone.dart' as tz;

/// Africa/Casablanca wall clock helpers.
///
/// Salon hours are 10:00–20:00 **in Casablanca**, not UTC. We never convert
/// those hours through UTC in a way that would shift the book to 17:00–02:00.
class Casa {
  Casa._();

  static late final tz.Location location;
  static bool _ready = false;

  static const openHour = 10;
  static const closeHour = 20;
  static const slotMinutes = 30;

  static void ensureInitialized() {
    if (_ready) return;
    tzdata.initializeTimeZones();
    location = tz.getLocation('Africa/Casablanca');
    _ready = true;
  }

  static tz.TZDateTime now() => tz.TZDateTime.now(location);

  /// Construct a wall-clock instant in Casablanca. Hour 10 is 10:00 at the salon.
  static tz.TZDateTime wall(
    int year,
    int month,
    int day, [
    int hour = 0,
    int minute = 0,
  ]) {
    return tz.TZDateTime(location, year, month, day, hour, minute);
  }

  static tz.TZDateTime atDate(tz.TZDateTime day, int hour, int minute) {
    return wall(day.year, day.month, day.day, hour, minute);
  }

  static tz.TZDateTime dateOnly(tz.TZDateTime d) => wall(d.year, d.month, d.day);

  static bool sameDay(tz.TZDateTime a, tz.TZDateTime b) =>
      a.year == b.year && a.month == b.month && a.day == b.day;

  static String hm(tz.TZDateTime t) =>
      '${t.hour.toString().padLeft(2, '0')}:${t.minute.toString().padLeft(2, '0')}';

  static String hmFromMinutes(int minutes) {
    final h = minutes ~/ 60;
    final m = minutes % 60;
    return '${h.toString().padLeft(2, '0')}:${m.toString().padLeft(2, '0')}';
  }

  static String fullDate(tz.TZDateTime t) => DateFormat('EEEE d MMMM').format(t);

  static String dayName(tz.TZDateTime t) => DateFormat('EEE').format(t);

  static String dayNum(tz.TZDateTime t) => DateFormat('d').format(t);

  static String monthDay(tz.TZDateTime t) => DateFormat('d MMM').format(t);

  static tz.TZDateTime mondayOf(tz.TZDateTime d) {
    final start = dateOnly(d);
    final shifted = start.subtract(Duration(days: start.weekday - 1));
    return wall(shifted.year, shifted.month, shifted.day);
  }

  /// Next [count] salon days including today, as Casablanca calendar dates.
  static List<tz.TZDateTime> nextDays(int count) {
    final today = dateOnly(now());
    return List.generate(count, (i) {
      final next = today.add(Duration(days: i));
      return wall(next.year, next.month, next.day);
    });
  }

  /// Start times on a 30-minute grid from 10:00 that still finish by 20:00.
  static List<tz.TZDateTime> slotsFor(tz.TZDateTime day, int durationMinutes) {
    final lastStart = closeHour * 60 - durationMinutes;
    final out = <tz.TZDateTime>[];
    for (var m = openHour * 60; m <= lastStart; m += slotMinutes) {
      out.add(wall(day.year, day.month, day.day, m ~/ 60, m % 60));
    }
    return out;
  }
}
