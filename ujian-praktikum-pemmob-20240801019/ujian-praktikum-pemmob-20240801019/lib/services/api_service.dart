import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:ujian_praktikum_pemmob/models/event_registration.dart';

class ApiException implements Exception {
  ApiException(this.message);
  final String message;

  @override
  String toString() => message;
}

class ApiService {
  ApiService({http.Client? client}) : _client = client ?? http.Client();

  final http.Client _client;

  static const String _base = 'https://jsonplaceholder.typicode.com';
  static const Duration _timeout = Duration(seconds: 15);

  /// GET https://jsonplaceholder.typicode.com/posts?_limit=5
  /// title -> eventName, body -> description, isRegistered = false.
  Future<List<EventRegistration>> fetchEvents() async {
    final res =
        await _client.get(Uri.parse('$_base/posts?_limit=5')).timeout(_timeout);
    if (res.statusCode != 200) {
      throw ApiException('GET failed (${res.statusCode})');
    }
    final list = jsonDecode(res.body) as List<dynamic>;
    return list
        .map((e) => EventRegistration.fromJson(e as Map<String, dynamic>))
        .toList();
  }

  /// POST https://jsonplaceholder.typicode.com/posts
  /// Deskripsi pada [reg] sudah memuat NIM (aturan Ganjil).
  Future<void> postRegistration(EventRegistration reg) async {
    final res = await _client
        .post(
          Uri.parse('$_base/posts'),
          headers: {'Content-Type': 'application/json; charset=UTF-8'},
          body: jsonEncode({
            'studentName': reg.studentName,
            'eventName': reg.eventName,
            'description': reg.description,
            'latitude': reg.latitude,
            'longitude': reg.longitude,
            'userId': 1,
          }),
        )
        .timeout(_timeout);
    if (res.statusCode != 201 && res.statusCode != 200) {
      throw ApiException('POST failed (${res.statusCode})');
    }
  }

  /// DELETE https://jsonplaceholder.typicode.com/posts/{id}
  Future<void> deleteEvent(int id) async {
    final res =
        await _client.delete(Uri.parse('$_base/posts/$id')).timeout(_timeout);
    if (res.statusCode != 200 && res.statusCode != 204) {
      throw ApiException('DELETE failed (${res.statusCode})');
    }
  }
}
