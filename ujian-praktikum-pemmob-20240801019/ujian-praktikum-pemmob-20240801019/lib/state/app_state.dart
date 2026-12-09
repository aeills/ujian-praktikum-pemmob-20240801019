import 'package:flutter/material.dart';
import 'package:ujian_praktikum_pemmob/app_config.dart';
import 'package:ujian_praktikum_pemmob/models/event_registration.dart';
import 'package:ujian_praktikum_pemmob/services/api_service.dart';
import 'package:ujian_praktikum_pemmob/services/location_service.dart';
import 'package:ujian_praktikum_pemmob/services/storage_service.dart';

class AppState extends ChangeNotifier {
  AppState({
    required this.api,
    required this.storage,
    required this.location,
    Locale? initialLocale,
  }) : locale = initialLocale ?? const Locale(kDefaultLanguageCode);

  final ApiService api;
  final StorageService storage;
  final LocationService location;

  List<EventRegistration> _events = [];

  /// true selama muat awal (database lokal / API).
  bool isLoading = true;

  /// true selama proses daftar / batal / hapus.
  bool isBusy = false;

  String? loadError;

  ThemeMode themeMode = ThemeMode.light;
  Locale locale;

  List<EventRegistration> get events => List.unmodifiable(_events);
  List<EventRegistration> get joinedEvents =>
      _events.where((e) => e.isRegistered).toList();
  int get joinedCount => countRegistered(_events);
  int get totalCount => _events.length;

  EventRegistration? byId(int id) {
    for (final e in _events) {
      if (e.id == id) return e;
    }
    return null;
  }

  // ---------- Pengaturan ----------
  void setDarkMode(bool dark) {
    themeMode = dark ? ThemeMode.dark : ThemeMode.light;
    notifyListeners();
  }

  void setLocale(Locale newLocale) {
    locale = newLocale;
    notifyListeners();
  }

  // ---------- Muat data ----------
  /// Alur sinkronisasi: muat data lokal dulu; jika kosong, GET 5 data awal
  /// dari API lalu simpan ke events.json.
  Future<void> init() async {
    isLoading = true;
    loadError = null;
    notifyListeners();
    try {
      var stored = await storage.load();
      if (stored.isEmpty) {
        stored = await api.fetchEvents();
        await storage.save(stored);
      }
      _events = stored;
    } catch (e) {
      loadError = e.toString();
    }
    isLoading = false;
    notifyListeners();
  }

  /// Paksa ambil ulang 5 data awal dari API (menimpa data lokal).
  Future<void> reloadFromApi() async {
    isLoading = true;
    loadError = null;
    notifyListeners();
    try {
      final fetched = await api.fetchEvents();
      _events = fetched;
      await storage.save(_events);
    } catch (e) {
      loadError = e.toString();
    }
    isLoading = false;
    notifyListeners();
  }

  // ---------- Aksi ----------
  /// Daftar kegiatan: ambil lokasi (LBS), POST ke API (deskripsi memuat NIM),
  /// lalu simpan ke database lokal. Melempar exception bila request gagal.
  Future<GeoPoint> register(int id, String studentName) {
    return _busy(() async {
      final current = byId(id);
      if (current == null) throw StateError('Event $id not found');

      final point = await location.getCurrentOrFallback();
      final updated = current.copyWith(
        studentName: studentName.trim(),
        isRegistered: true,
        latitude: point.latitude,
        longitude: point.longitude,
        description: appendNim(current.description),
      );
      await api.postRegistration(updated);
      _replace(updated);
      await storage.save(_events);
      return point;
    });
  }

  /// Batalkan pendaftaran: HTTP DELETE berdasarkan ID, lalu reset status.
  Future<void> cancelRegistration(int id) {
    return _busy(() async {
      final current = byId(id);
      if (current == null) return;
      await api.deleteEvent(id);
      _replace(current.copyWith(
        studentName: '',
        isRegistered: false,
        latitude: 0.0,
        longitude: 0.0,
      ));
      await storage.save(_events);
    });
  }

  /// Hapus item: HTTP DELETE berdasarkan ID, lalu hapus dari daftar.
  Future<void> deleteEvent(int id) {
    return _busy(() async {
      await api.deleteEvent(id);
      _events = _events.where((e) => e.id != id).toList();
      await storage.save(_events);
    });
  }

  // ---------- Helper ----------
  void _replace(EventRegistration updated) {
    _events = [
      for (final e in _events) e.id == updated.id ? updated : e,
    ];
  }

  Future<T> _busy<T>(Future<T> Function() action) async {
    isBusy = true;
    notifyListeners();
    try {
      return await action();
    } finally {
      isBusy = false;
      notifyListeners();
    }
  }
}
