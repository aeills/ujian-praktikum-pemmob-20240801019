import 'dart:async';

import 'package:flutter/material.dart';
import 'package:ujian_praktikum_pemmob/app.dart';
import 'package:ujian_praktikum_pemmob/services/api_service.dart';
import 'package:ujian_praktikum_pemmob/services/location_service.dart';
import 'package:ujian_praktikum_pemmob/services/storage_service.dart';
import 'package:ujian_praktikum_pemmob/state/app_state.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  final appState = AppState(
    api: ApiService(),
    storage: StorageService(),
    location: LocationService(),
  );
  // Muat data lokal (events.json); jika kosong, GET 5 data dari API.
  unawaited(appState.init());
  runApp(CampusEventsApp(appState: appState));
}
