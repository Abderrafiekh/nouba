enum AppointmentStatus { confirmed, arrived, noShow }

extension AppointmentStatusX on AppointmentStatus {
  String get label => switch (this) {
        AppointmentStatus.confirmed => 'Confirmed',
        AppointmentStatus.arrived => 'Arrived',
        AppointmentStatus.noShow => 'No-show',
      };

  String get key => name;

  static AppointmentStatus fromKey(String key) {
    return AppointmentStatus.values.firstWhere(
      (e) => e.name == key,
      orElse: () => AppointmentStatus.confirmed,
    );
  }
}

class SalonService {
  const SalonService({
    required this.id,
    required this.name,
    required this.priceMad,
    required this.durationMinutes,
    required this.description,
    required this.imageAsset,
  });

  final String id;
  final String name;
  final int priceMad;
  final int durationMinutes;
  final String description;
  final String imageAsset;

  String get durationLabel {
    final h = durationMinutes ~/ 60;
    final m = durationMinutes % 60;
    if (h == 0) return '${m}min';
    if (m == 0) return '${h}h';
    return '${h}h ${m}min';
  }

  String get priceLabel => '$priceMad MAD';

  SalonService copyWith({
    String? name,
    int? priceMad,
    int? durationMinutes,
    String? description,
    String? imageAsset,
  }) {
    return SalonService(
      id: id,
      name: name ?? this.name,
      priceMad: priceMad ?? this.priceMad,
      durationMinutes: durationMinutes ?? this.durationMinutes,
      description: description ?? this.description,
      imageAsset: imageAsset ?? this.imageAsset,
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'name': name,
        'priceMad': priceMad,
        'durationMinutes': durationMinutes,
        'description': description,
        'imageAsset': imageAsset,
      };

  factory SalonService.fromJson(Map<String, dynamic> json) {
    return SalonService(
      id: json['id'] as String,
      name: json['name'] as String,
      priceMad: json['priceMad'] as int,
      durationMinutes: json['durationMinutes'] as int,
      description: json['description'] as String,
      imageAsset: json['imageAsset'] as String? ?? '',
    );
  }
}

class Appointment {
  const Appointment({
    required this.id,
    required this.clientName,
    required this.phone,
    required this.serviceId,
    required this.year,
    required this.month,
    required this.day,
    required this.hour,
    required this.minute,
    this.note,
    this.status = AppointmentStatus.confirmed,
    this.noShowRisk = false,
    this.firstVisit = false,
  });

  final String id;
  final String clientName;
  final String phone;
  final String? note;
  final String serviceId;
  final int year;
  final int month;
  final int day;
  final int hour;
  final int minute;
  final AppointmentStatus status;
  final bool noShowRisk;
  final bool firstVisit;

  int get startMinutes => hour * 60 + minute;

  String get timeLabel =>
      '${hour.toString().padLeft(2, '0')}:${minute.toString().padLeft(2, '0')}';

  String get dateKey =>
      '$year-${month.toString().padLeft(2, '0')}-${day.toString().padLeft(2, '0')}';

  bool isOn(int y, int m, int d) => year == y && month == m && day == d;

  Appointment copyWith({
    AppointmentStatus? status,
    bool? noShowRisk,
    String? clientName,
    String? phone,
    String? note,
    String? serviceId,
    int? hour,
    int? minute,
  }) {
    return Appointment(
      id: id,
      clientName: clientName ?? this.clientName,
      phone: phone ?? this.phone,
      note: note ?? this.note,
      serviceId: serviceId ?? this.serviceId,
      year: year,
      month: month,
      day: day,
      hour: hour ?? this.hour,
      minute: minute ?? this.minute,
      status: status ?? this.status,
      noShowRisk: noShowRisk ?? this.noShowRisk,
      firstVisit: firstVisit,
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'clientName': clientName,
        'phone': phone,
        'note': note,
        'serviceId': serviceId,
        'year': year,
        'month': month,
        'day': day,
        'hour': hour,
        'minute': minute,
        'status': status.key,
        'noShowRisk': noShowRisk,
        'firstVisit': firstVisit,
      };

  factory Appointment.fromJson(Map<String, dynamic> json) {
    return Appointment(
      id: json['id'] as String,
      clientName: json['clientName'] as String,
      phone: json['phone'] as String,
      note: json['note'] as String?,
      serviceId: json['serviceId'] as String,
      year: json['year'] as int,
      month: json['month'] as int,
      day: json['day'] as int,
      hour: json['hour'] as int,
      minute: json['minute'] as int,
      status: AppointmentStatusX.fromKey(json['status'] as String? ?? 'confirmed'),
      noShowRisk: json['noShowRisk'] as bool? ?? false,
      firstVisit: json['firstVisit'] as bool? ?? false,
    );
  }
}

class SalonSettings {
  const SalonSettings({
    required this.businessName,
    required this.whatsappReminders,
    required this.reminderTemplate,
  });

  final String businessName;
  final bool whatsappReminders;
  final String reminderTemplate;

  static const defaults = SalonSettings(
    businessName: 'Maison Noor',
    whatsappReminders: true,
    reminderTemplate:
        'Salam, rappel de votre rendez-vous demain à {time} chez Maison Noor.',
  );

  SalonSettings copyWith({
    String? businessName,
    bool? whatsappReminders,
    String? reminderTemplate,
  }) {
    return SalonSettings(
      businessName: businessName ?? this.businessName,
      whatsappReminders: whatsappReminders ?? this.whatsappReminders,
      reminderTemplate: reminderTemplate ?? this.reminderTemplate,
    );
  }

  Map<String, dynamic> toJson() => {
        'businessName': businessName,
        'whatsappReminders': whatsappReminders,
        'reminderTemplate': reminderTemplate,
      };

  factory SalonSettings.fromJson(Map<String, dynamic> json) {
    return SalonSettings(
      businessName: json['businessName'] as String? ?? defaults.businessName,
      whatsappReminders:
          json['whatsappReminders'] as bool? ?? defaults.whatsappReminders,
      reminderTemplate:
          json['reminderTemplate'] as String? ?? defaults.reminderTemplate,
    );
  }
}
