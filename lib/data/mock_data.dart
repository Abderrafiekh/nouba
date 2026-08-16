import 'package:timezone/timezone.dart' as tz;

import 'casablanca.dart';
import 'assets.dart';
import 'models.dart';

class MockData {
  MockData._();

  static const salonType = 'Salon de coiffure';
  static const salonName = 'Maison Noor';
  static const neighborhood = 'Maarif, Casablanca';
  static const ownerFirstName = 'Fatima';
  static const ownerFullName = 'Fatima Berrada';
  static const ownerEmail = 'fatima@maisonnoor.ma';

  static const services = <SalonService>[
    SalonService(
      id: 'coupe',
      name: 'Coupe femme',
      priceMad: 180,
      durationMinutes: 45,
      description:
          'A considered cut for Casablanca light — from a weekday in Maarif to dinner in Anfa.',
      imageAsset: NoubaAssets.coupe,
    ),
    SalonService(
      id: 'color',
      name: 'Color',
      priceMad: 450,
      durationMinutes: 120,
      description:
          'Balayage or a full couleur, mixed for sun on the Corniche and office days on Zerktouni.',
      imageAsset: NoubaAssets.color,
    ),
    SalonService(
      id: 'brushing',
      name: 'Brushing',
      priceMad: 120,
      durationMinutes: 45,
      description:
          'A polished brushing that holds through the Atlantic breeze off Ain Diab.',
      imageAsset: NoubaAssets.brushing,
    ),
    SalonService(
      id: 'hammam',
      name: 'Hammam + gommage',
      priceMad: 250,
      durationMinutes: 90,
      description:
          'Steam, black soap, and a gommage that feels like a Friday in the medina — without leaving Maarif.',
      imageAsset: NoubaAssets.hammam,
    ),
    SalonService(
      id: 'soin',
      name: 'Soin visage',
      priceMad: 300,
      durationMinutes: 60,
      description:
          'A quiet hour for skin that knows ocean air and red-city dust.',
      imageAsset: NoubaAssets.facial,
    ),
  ];

  static Appointment _apt({
    required String id,
    required String name,
    required String phone,
    required String serviceId,
    required tz.TZDateTime when,
    AppointmentStatus status = AppointmentStatus.confirmed,
    bool noShowRisk = false,
    bool firstVisit = false,
    String? note,
  }) {
    return Appointment(
      id: id,
      clientName: name,
      phone: phone,
      serviceId: serviceId,
      year: when.year,
      month: when.month,
      day: when.day,
      hour: when.hour,
      minute: when.minute,
      status: status,
      noShowRisk: noShowRisk,
      firstVisit: firstVisit,
      note: note,
    );
  }

  static tz.TZDateTime _t(tz.TZDateTime day, int h, int m) =>
      Casa.atDate(day, h, m);

  /// Seed ~8 chairs for today plus a lived-in week so Calendar is not empty.
  static List<Appointment> seedBook(tz.TZDateTime today) {
    final d = Casa.dateOnly(today);
    final apts = <Appointment>[
      _apt(
        id: _id(d, 1),
        name: 'Amina El Fassi',
        phone: '0661234578',
        serviceId: 'coupe',
        when: _t(d, 10, 0),
        status: AppointmentStatus.arrived,
        note: 'Usual fringe, a little shorter.',
      ),
      _apt(
        id: _id(d, 2),
        name: 'Leila Tazi',
        phone: '0671882201',
        serviceId: 'brushing',
        when: _t(d, 10, 45),
        status: AppointmentStatus.arrived,
      ),
      _apt(
        id: _id(d, 3),
        name: 'Sara Benjelloun',
        phone: '0667453390',
        serviceId: 'soin',
        when: _t(d, 11, 30),
        status: AppointmentStatus.confirmed,
      ),
      _apt(
        id: _id(d, 4),
        name: 'Nadia Chraibi',
        phone: '0704128891',
        serviceId: 'color',
        when: _t(d, 13, 0),
        status: AppointmentStatus.confirmed,
        noShowRisk: true,
        firstVisit: true,
        note: 'First visit — asked via Instagram.',
      ),
      _apt(
        id: _id(d, 5),
        name: 'Imane Kadiri',
        phone: '0665982104',
        serviceId: 'hammam',
        when: _t(d, 15, 0),
        status: AppointmentStatus.confirmed,
      ),
      _apt(
        id: _id(d, 6),
        name: 'Yasmine Alami',
        phone: '0673340192',
        serviceId: 'coupe',
        when: _t(d, 16, 30),
        status: AppointmentStatus.confirmed,
      ),
      _apt(
        id: _id(d, 7),
        name: 'Kenza Bennani',
        phone: '0662017783',
        serviceId: 'brushing',
        when: _t(d, 17, 30),
        status: AppointmentStatus.confirmed,
        note: 'Wedding guest tonight in Gauthier.',
      ),
      _apt(
        id: _id(d, 8),
        name: 'Ghita Lahlou',
        phone: '0708891456',
        serviceId: 'soin',
        when: _t(d, 18, 15),
        status: AppointmentStatus.confirmed,
      ),
    ];

    final monday = Casa.mondayOf(d);
    void addDay(int offset, List<List<Object>> rows) {
      final day = monday.add(Duration(days: offset));
      if (Casa.sameDay(day, d)) return;
      var i = 0;
      for (final row in rows) {
        i++;
        apts.add(
          _apt(
            id: _id(day, i),
            name: row[0] as String,
            phone: row[1] as String,
            serviceId: row[2] as String,
            when: _t(day, row[3] as int, row[4] as int),
          ),
        );
      }
    }

    addDay(0, [
      ['Salma Fassi', '0664012290', 'coupe', 11, 0],
      ['Meriem Bennis', '0672201984', 'color', 14, 0],
      ['Hanae Ouazzani', '0703312458', 'brushing', 17, 0],
    ]);
    addDay(1, [
      ['Rania Squalli', '0667781203', 'soin', 10, 30],
      ['Aicha Bennani', '0674419082', 'hammam', 15, 0],
    ]);
    addDay(2, [
      ['Nour El Khatib', '0665123340', 'coupe', 10, 0],
      ['Lina Cherkaoui', '0706678211', 'brushing', 12, 0],
      ['Sara', '0668901122', 'soin', 16, 0],
    ]);
    addDay(3, [
      ['Zineb Kadiri', '0671093345', 'color', 11, 0],
      ['Ines Tazi', '0663347781', 'coupe', 15, 30],
    ]);
    addDay(4, [
      ['Salma Fassi', '0664012290', 'brushing', 10, 0],
      ['Amina El Fassi', '0661234578', 'hammam', 12, 0],
      ['Leila Tazi', '0671882201', 'coupe', 14, 30],
      ['Yasmine Alami', '0673340192', 'soin', 17, 0],
    ]);
    addDay(5, [
      ['Ghita Lahlou', '0708891456', 'coupe', 10, 30],
      ['Kenza Bennani', '0662017783', 'color', 12, 0],
      ['Imane Kadiri', '0665982104', 'brushing', 15, 0],
      ['Nadia Chraibi', '0704128891', 'soin', 16, 30],
      ['Meriem Bennis', '0672201984', 'hammam', 18, 0],
    ]);
    addDay(6, [
      ['Hanae Ouazzani', '0703312458', 'coupe', 11, 0],
      ['Rania Squalli', '0667781203', 'brushing', 13, 0],
    ]);

    return apts;
  }

  static String _id(tz.TZDateTime day, int n) =>
      'seed-${day.year}-${day.month.toString().padLeft(2, '0')}-${day.day.toString().padLeft(2, '0')}-$n';
}
