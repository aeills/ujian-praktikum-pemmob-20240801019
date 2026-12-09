import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ujian_praktikum_pemmob/app.dart';
import 'package:ujian_praktikum_pemmob/app_config.dart';
import 'package:ujian_praktikum_pemmob/state/app_state.dart';

import 'test_helpers.dart';

Future<AppState> _pumpApp(WidgetTester tester) async {
  final state = AppState(
    api: FakeApiService(),
    storage: FakeStorageService(),
    location: FakeLocationService(),
  );
  await state.init();
  await tester.pumpWidget(CampusEventsApp(appState: state));
  await tester.pumpAndSettle();
  return state;
}

Future<void> _enterPortal(WidgetTester tester) async {
  await tester.tap(find.byKey(const Key('enterPortalButton')));
  await tester.pumpAndSettle();
}

void main() {
  testWidgets('Splash menampilkan NIM, bahasa awal Inggris (NIM Ganjil)',
      (tester) async {
    await _pumpApp(tester);

    expect(find.text(kNim), findsOneWidget);
    expect(find.text('Enter Event Portal'), findsOneWidget);
    expect(find.text('$kNim - Campus Events'), findsOneWidget);
  });

  testWidgets('Judul AppBar diawali NIM dan layout memakai ListView',
      (tester) async {
    await _pumpApp(tester);
    await _enterPortal(tester);

    // Format Ganjil: '[NIM] - [Judul]'
    expect(find.text('20240801019 - Campus Events'), findsOneWidget);
    expect(find.byType(ListView), findsWidgets);
    expect(find.byType(GridView), findsNothing);
  });

  testWidgets('Form pendaftaran: nama kosong ditolak, nama terisi berhasil',
      (tester) async {
    final state = await _pumpApp(tester);
    await _enterPortal(tester);

    // Buka detail kegiatan pertama.
    await tester.tap(find.text('Event 1'));
    await tester.pumpAndSettle();
    expect(find.text('$kNim - Event Detail'), findsOneWidget);

    // Submit dengan nama kosong -> pesan validasi.
    await tester.ensureVisible(find.byKey(const Key('registerButton')));
    await tester.tap(find.byKey(const Key('registerButton')));
    await tester.pump();
    expect(find.text('Student name must not be empty'), findsOneWidget);
    expect(state.joinedCount, 0);

    // Isi nama -> pendaftaran berhasil.
    await tester.enterText(find.byType(TextFormField), 'Andi');
    await tester.tap(find.byKey(const Key('registerButton')));
    await tester.pumpAndSettle();

    expect(find.text('Registration successful'), findsOneWidget);
    expect(state.joinedCount, 1);
  });
}
