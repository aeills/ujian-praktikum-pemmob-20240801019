import 'package:flutter_test/flutter_test.dart';
import 'package:ujian_praktikum_pemmob/models/event_registration.dart';

void main() {
  group('EventRegistration.fromJson', () {
    test('mengonversi JSON JSONPlaceholder /posts menjadi objek', () {
      final json = {
        'userId': 1,
        'id': 1,
        'title': 'Seminar Teknologi',
        'body': 'Diskusi perkembangan teknologi',
      };

      final e = EventRegistration.fromJson(json);

      expect(e.id, 1);
      expect(e.eventName, 'Seminar Teknologi'); // title -> eventName
      expect(e.description, 'Diskusi perkembangan teknologi'); // body
    });

    test('nilai default: isRegistered false, nama kosong, koordinat 0.0', () {
      final e = EventRegistration.fromJson({
        'id': 2,
        'title': 'Workshop Flutter',
        'body': 'Belajar Flutter',
      });

      expect(e.isRegistered, false);
      expect(e.studentName, '');
      expect(e.latitude, 0.0);
      expect(e.longitude, 0.0);
    });

    test('toJson lalu fromJson menghasilkan data yang sama', () {
      const original = EventRegistration(
        id: 3,
        studentName: 'Andi',
        eventName: 'Seminar',
        description: 'Deskripsi',
        isRegistered: true,
        latitude: -6.1754,
        longitude: 106.8272,
      );

      final copy = EventRegistration.fromJson(original.toJson());

      expect(copy.id, original.id);
      expect(copy.studentName, 'Andi');
      expect(copy.eventName, 'Seminar');
      expect(copy.description, 'Deskripsi');
      expect(copy.isRegistered, true);
      expect(copy.latitude, -6.1754);
      expect(copy.longitude, 106.8272);
    });
  });
}
