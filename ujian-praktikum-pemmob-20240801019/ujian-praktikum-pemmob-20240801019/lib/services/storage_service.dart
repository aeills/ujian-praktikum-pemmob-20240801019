import 'dart:convert';
import 'dart:io';

import 'package:path_provider/path_provider.dart';
import 'package:ujian_praktikum_pemmob/models/event_registration.dart';

/// Penyimpanan persisten ke file lokal events.json (path_provider).
class StorageService {
  Future<File> _file() async {
    final dir = await getApplicationDocumentsDirectory();
    return File('${dir.path}/events.json');
  }

  /// Mengembalikan list kosong bila file belum ada / rusak.
  Future<List<EventRegistration>> load() async {
    try {
      final file = await _file();
      if (!await file.exists()) return [];
      final text = await file.readAsString();
      if (text.trim().isEmpty) return [];
      final data = jsonDecode(text) as List<dynamic>;
      return data
          .map((e) => EventRegistration.fromJson(e as Map<String, dynamic>))
          .toList();
    } catch (_) {
      return [];
    }
  }

  Future<void> save(List<EventRegistration> events) async {
    final file = await _file();
    await file.writeAsString(
      jsonEncode(events.map((e) => e.toJson()).toList()),
    );
  }
}
