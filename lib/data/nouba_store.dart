import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:timezone/timezone.dart' as tz;

import 'assets.dart';
import 'casablanca.dart';
import 'mock_data.dart';
import 'models.dart';

class NoubaStore extends ChangeNotifier {
  static const _kAppointments = 'nouba.appointments';
  static const _kServices = 'nouba.services';
  static const _kSettings = 'nouba.settings';

  List<Appointment> _appointments = [];
  List<SalonService> _services = List.of(MockData.services);
  SalonSettings _settings = SalonSettings.defaults;

  List<Appointment> get appointments => List.unmodifiable(_appointments);
  List<SalonService> get services => List.unmodifiable(_services);
  SalonSettings get settings => _settings;

  SalonService serviceById(String id) {
    return _services.firstWhere(
      (s) => s.id == id,
      orElse: () => _services.first,
    );
  }

  Future<void> init() async {
    Casa.ensureInitialized();
    final prefs = await SharedPreferences.getInstance();
    final rawApts = prefs.getString(_kAppointments);
    final rawServices = prefs.getString(_kServices);
    final rawSettings = prefs.getString(_kSettings);

    if (rawServices != null) {
      final list = jsonDecode(rawServices) as List<dynamic>;
      _services = list
          .map((e) => SalonService.fromJson(e as Map<String, dynamic>))
          .map((s) => s.imageAsset.isEmpty
              ? s.copyWith(imageAsset: NoubaAssets.forService(s.id))
              : s)
          .toList();
    }
    if (rawSettings != null) {
      _settings = SalonSettings.fromJson(
        jsonDecode(rawSettings) as Map<String, dynamic>,
      );
    }
    if (rawApts != null) {
      final list = jsonDecode(rawApts) as List<dynamic>;
      _appointments = list
          .map((e) => Appointment.fromJson(e as Map<String, dynamic>))
          .toList();
    }

    _ensureSeededWeek();
    await _persist();
    notifyListeners();
  }

  void _ensureSeededWeek() {
    final today = Casa.dateOnly(Casa.now());
    final seeded = MockData.seedBook(today);
    final existingIds = _appointments.map((a) => a.id).toSet();
    var added = false;
    for (final a in seeded) {
      if (!existingIds.contains(a.id)) {
        _appointments.add(a);
        added = true;
      }
    }
    if (added) {
      _appointments.sort(_compare);
    }
  }

  int _compare(Appointment a, Appointment b) {
    final da = DateTime(a.year, a.month, a.day, a.hour, a.minute);
    final db = DateTime(b.year, b.month, b.day, b.hour, b.minute);
    return da.compareTo(db);
  }

  List<Appointment> forDay(tz.TZDateTime day) {
    final list = _appointments
        .where((a) => a.isOn(day.year, day.month, day.day))
        .toList()
      ..sort(_compare);
    return list;
  }

  List<Appointment> get todayBook => forDay(Casa.now());

  int get todayCount =>
      todayBook.where((a) => a.status != AppointmentStatus.noShow).length;

  int get todayMad {
    var sum = 0;
    for (final a in todayBook) {
      if (a.status == AppointmentStatus.noShow) continue;
      sum += serviceById(a.serviceId).priceMad;
    }
    return sum;
  }

  int get noShowRiskCount => todayBook
      .where(
        (a) => a.noShowRisk && a.status == AppointmentStatus.confirmed,
      )
      .length;

  Appointment? get nextUp {
    final now = Casa.now();
    final remaining = todayBook.where((a) {
      if (a.status == AppointmentStatus.noShow) return false;
      if (a.status == AppointmentStatus.arrived) return false;
      final start = Casa.wall(a.year, a.month, a.day, a.hour, a.minute);
      return !start.isBefore(now);
    }).toList()
      ..sort(_compare);
    if (remaining.isNotEmpty) return remaining.first;
    return null;
  }

  bool isTaken({
    required tz.TZDateTime start,
    required int durationMinutes,
    String? ignoreId,
  }) {
    final startMin = start.hour * 60 + start.minute;
    final endMin = startMin + durationMinutes;
    for (final a in forDay(start)) {
      if (a.id == ignoreId) continue;
      if (a.status == AppointmentStatus.noShow) continue;
      final otherDur = serviceById(a.serviceId).durationMinutes;
      final aStart = a.startMinutes;
      final aEnd = aStart + otherDur;
      if (aStart < endMin && startMin < aEnd) return true;
    }
    return false;
  }

  Future<Appointment> addBooking({
    required String clientName,
    required String phone,
    required String serviceId,
    required tz.TZDateTime start,
    String? note,
  }) async {
    final apt = Appointment(
      id: 'book-${DateTime.now().millisecondsSinceEpoch}',
      clientName: clientName.trim(),
      phone: phone,
      note: note,
      serviceId: serviceId,
      year: start.year,
      month: start.month,
      day: start.day,
      hour: start.hour,
      minute: start.minute,
    );
    _appointments.add(apt);
    _appointments.sort(_compare);
    await _persist();
    notifyListeners();
    return apt;
  }

  Future<void> setStatus(String id, AppointmentStatus status) async {
    _appointments = _appointments
        .map((a) => a.id == id ? a.copyWith(status: status) : a)
        .toList();
    await _persist();
    notifyListeners();
  }

  Future<void> updateService(SalonService service) async {
    _services = _services.map((s) => s.id == service.id ? service : s).toList();
    await _persist();
    notifyListeners();
  }

  Future<void> updateSettings(SalonSettings settings) async {
    _settings = settings;
    await _persist();
    notifyListeners();
  }

  Future<void> _persist() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(
      _kAppointments,
      jsonEncode(_appointments.map((a) => a.toJson()).toList()),
    );
    await prefs.setString(
      _kServices,
      jsonEncode(_services.map((s) => s.toJson()).toList()),
    );
    await prefs.setString(_kSettings, jsonEncode(_settings.toJson()));
  }
}

class NoubaScope extends InheritedNotifier<NoubaStore> {
  const NoubaScope({
    super.key,
    required NoubaStore store,
    required super.child,
  }) : super(notifier: store);

  static NoubaStore of(BuildContext context) {
    final scope = context.dependOnInheritedWidgetOfExactType<NoubaScope>();
    assert(scope != null, 'NoubaScope not found');
    return scope!.notifier!;
  }
}
