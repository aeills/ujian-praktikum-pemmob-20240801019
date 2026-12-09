import 'package:flutter_test/flutter_test.dart';
import 'package:ujian_praktikum_pemmob/app_config.dart';
import 'package:ujian_praktikum_pemmob/models/event_registration.dart';
import 'package:ujian_praktikum_pemmob/state/app_state.dart';

import 'test_helpers.dart';

AppState _newState(FakeApiService api, FakeStorageService storage) => AppState(
      api: api,
      storage: storage,
      location: FakeLocationService(),
    );

void main() {
  test('countRegistered menghitung isRegistered == true', () {
    const events = [
      EventRegistration(
          id: 1, eventName: 'A', description: '', isRegistered: true),
      EventRegistration(id: 2, eventName: 'B', description: ''),
      EventRegistration(
          id: 3, eventName: 'C', description: '', isRegistered: true),
    ];
    expect(countRegistered(events), 2);
  });

  test('init: data lokal kosong -> GET 5 data dari API lalu disimpan', () async {
    final api = FakeApiService();
    final storage = FakeStorageService();
    final state = _newState(api, storage);

    await state.init();

    expect(api.calls, ['GET']);
    expect(state.totalCount, 5);
    expect(storage.saved.length, 5);
    expect(state.isLoading, false);
  });

  test('init: data lokal sudah ada -> API tidak dipanggil', () async {
    final api = FakeApiService();
    final storage = FakeStorageService()
      ..saved = [
        const EventRegistration(id: 9, eventName: 'Lokal', description: 'x'),
      ];
    final state = _newState(api, storage);

    await state.init();

    expect(api.calls, isEmpty);
    expect(state.totalCount, 1);
  });

  test('jumlah kegiatan diikuti bertambah saat daftar, berkurang saat batal',
      () async {
    final api = FakeApiService();
    final state = _newState(api, FakeStorageService());
    await state.init();
    expect(state.joinedCount, 0);

    await state.register(1, 'Andi');
    expect(state.joinedCount, 1);
    expect(state.byId(1)!.studentName, 'Andi');
    expect(state.byId(1)!.latitude, -6.2);
    expect(api.calls, contains('POST'));

    await state.register(2, 'Budi');
    expect(state.joinedCount, 2);

    await state.cancelRegistration(1);
    expect(state.joinedCount, 1);
    expect(state.byId(1)!.isRegistered, false);
    expect(api.calls, contains('DELETE 1'));
  });

  test('aturan Ganjil: NIM tercantum pada deskripsi data POST', () async {
    final api = FakeApiService();
    final state = _newState(api, FakeStorageService());
    await state.init();

    await state.register(1, 'Andi');

    expect(api.lastPosted!.description, contains(kNim));
    expect(state.byId(1)!.description, contains(kNim));
  });

  test('deleteEvent menghapus item dan mengirim DELETE', () async {
    final api = FakeApiService();
    final state = _newState(api, FakeStorageService());
    await state.init();

    await state.deleteEvent(3);

    expect(state.totalCount, 4);
    expect(state.byId(3), isNull);
    expect(api.calls, contains('DELETE 3'));
  });
}
