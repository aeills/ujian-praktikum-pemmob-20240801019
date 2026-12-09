import 'package:ujian_praktikum_pemmob/models/event_registration.dart';
import 'package:ujian_praktikum_pemmob/services/api_service.dart';
import 'package:ujian_praktikum_pemmob/services/location_service.dart';
import 'package:ujian_praktikum_pemmob/services/storage_service.dart';

class FakeApiService implements ApiService {
  final List<String> calls = [];
  EventRegistration? lastPosted;

  @override
  Future<List<EventRegistration>> fetchEvents() async {
    calls.add('GET');
    return List.generate(
      5,
      (i) => EventRegistration(
        id: i + 1,
        eventName: 'Event ${i + 1}',
        description: 'Body ${i + 1}',
      ),
    );
  }

  @override
  Future<void> postRegistration(EventRegistration reg) async {
    calls.add('POST');
    lastPosted = reg;
  }

  @override
  Future<void> deleteEvent(int id) async {
    calls.add('DELETE $id');
  }
}

class FakeStorageService implements StorageService {
  List<EventRegistration> saved = [];

  @override
  Future<List<EventRegistration>> load() async => List.of(saved);

  @override
  Future<void> save(List<EventRegistration> events) async {
    saved = List.of(events);
  }
}

class FakeLocationService implements LocationService {
  @override
  Future<GeoPoint> getCurrentOrFallback() async =>
      const GeoPoint(-6.2, 106.8);
}
