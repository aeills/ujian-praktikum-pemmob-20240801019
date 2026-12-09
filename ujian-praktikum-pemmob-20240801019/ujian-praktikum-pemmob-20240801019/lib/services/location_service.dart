import 'package:geolocator/geolocator.dart';
import 'package:ujian_praktikum_pemmob/app_config.dart';

class GeoPoint {
  const GeoPoint(this.latitude, this.longitude, {this.isFallback = false});

  final double latitude;
  final double longitude;

  /// true bila koordinat berasal dari fallback kampus (izin ditolak / GPS mati).
  final bool isFallback;
}

class LocationService {
  static const GeoPoint _fallback = GeoPoint(
    kFallbackLatitude,
    kFallbackLongitude,
    isFallback: true,
  );

  /// Ambil lokasi saat ini dengan geolocator; bila gagal / izin ditolak,
  /// kembalikan koordinat fallback kampus.
  Future<GeoPoint> getCurrentOrFallback() async {
    try {
      final enabled = await Geolocator.isLocationServiceEnabled();
      if (!enabled) return _fallback;

      var permission = await Geolocator.checkPermission();
      if (permission == LocationPermission.denied) {
        permission = await Geolocator.requestPermission();
      }
      if (permission == LocationPermission.denied ||
          permission == LocationPermission.deniedForever) {
        return _fallback;
      }

      final pos = await Geolocator.getCurrentPosition(
        locationSettings: const LocationSettings(
          accuracy: LocationAccuracy.high,
          timeLimit: Duration(seconds: 10),
        ),
      );
      return GeoPoint(pos.latitude, pos.longitude);
    } catch (_) {
      return _fallback;
    }
  }
}
