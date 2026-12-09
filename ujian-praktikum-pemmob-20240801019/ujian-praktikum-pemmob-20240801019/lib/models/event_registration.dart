class EventRegistration {
  final int id;
  final String studentName;
  final String eventName;
  final String description;
  final bool isRegistered;
  final double latitude;
  final double longitude;

  const EventRegistration({
    required this.id,
    this.studentName = '',
    required this.eventName,
    required this.description,
    this.isRegistered = false,
    this.latitude = 0.0,
    this.longitude = 0.0,
  });

  /// Dipakai untuk dua sumber JSON:
  /// 1. Respons API JSONPlaceholder (`title` -> eventName, `body` -> description)
  /// 2. File lokal events.json (hasil [toJson]).
  factory EventRegistration.fromJson(Map<String, dynamic> json) {
    return EventRegistration(
      id: (json['id'] as num).toInt(),
      studentName: (json['studentName'] ?? '') as String,
      eventName: (json['eventName'] ?? json['title'] ?? '') as String,
      description: (json['description'] ?? json['body'] ?? '') as String,
      isRegistered: (json['isRegistered'] ?? false) as bool,
      latitude: (json['latitude'] as num?)?.toDouble() ?? 0.0,
      longitude: (json['longitude'] as num?)?.toDouble() ?? 0.0,
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'studentName': studentName,
        'eventName': eventName,
        'description': description,
        'isRegistered': isRegistered,
        'latitude': latitude,
        'longitude': longitude,
      };

  EventRegistration copyWith({
    String? studentName,
    String? eventName,
    String? description,
    bool? isRegistered,
    double? latitude,
    double? longitude,
  }) {
    return EventRegistration(
      id: id,
      studentName: studentName ?? this.studentName,
      eventName: eventName ?? this.eventName,
      description: description ?? this.description,
      isRegistered: isRegistered ?? this.isRegistered,
      latitude: latitude ?? this.latitude,
      longitude: longitude ?? this.longitude,
    );
  }
}

/// Jumlah kegiatan dengan isRegistered == true.
int countRegistered(Iterable<EventRegistration> events) =>
    events.where((e) => e.isRegistered).length;
