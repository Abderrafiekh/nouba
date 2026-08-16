import 'package:flutter_test/flutter_test.dart';
import 'package:nouba/data/casablanca.dart';

void main() {
  setUpAll(Casa.ensureInitialized);

  test('slots are 10:00–20:00 Africa/Casablanca wall time', () {
    final day = Casa.wall(2026, 8, 16);
    final slots = Casa.slotsFor(day, 45);
    expect(slots, isNotEmpty);
    expect(slots.first.hour, 10);
    expect(slots.first.minute, 0);
    expect(slots.first.location.name, 'Africa/Casablanca');
    // The UTC-shift bug would move the opening from 10:00 to 17:00.
    expect(slots.first.hour, isNot(equals(2)));
    for (final s in slots) {
      expect(s.location.name, 'Africa/Casablanca');
      final start = s.hour * 60 + s.minute;
      expect(start, greaterThanOrEqualTo(10 * 60));
      expect(start + 45, lessThanOrEqualTo(20 * 60));
    }
    expect(slots.last.hour, lessThan(20));
  });

  test('now() is Casablanca, not a UTC DateTime used as wall clock', () {
    final now = Casa.now();
    expect(now.location.name, 'Africa/Casablanca');
  });
}
