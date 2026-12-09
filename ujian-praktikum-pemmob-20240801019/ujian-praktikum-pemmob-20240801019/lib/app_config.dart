// Konfigurasi identitas & ketentuan NIM.
// NIM 20240801019 -> digit terakhir 9 -> GANJIL.
// Ketentuan Ganjil: AppBar '[NIM] - [Judul]', ListView, tema Hijau/Teal,
// bahasa awal Inggris (en), NIM dicantumkan pada deskripsi data POST.

/// TODO: isi dengan data dirimu sebelum demo / screenshot.
const String kNim = '20240801019';
const String kStudentFullName = 'ISI NAMA LENGKAP';
const String kClassName = 'ISI KELAS';

const String kNimCategory = 'Ganjil';
const String kExamPackage = 'Paket 4 - Campus Events';

/// Bahasa awal aplikasi (Ganjil = Inggris).
const String kDefaultLanguageCode = 'en';

/// Koordinat fallback (dipakai bila izin lokasi ditolak / emulator tanpa GPS).
/// TODO: ganti dengan koordinat kampusmu bila perlu.
const double kFallbackLatitude = -6.1754;
const double kFallbackLongitude = 106.8272;

/// Format judul AppBar NIM Ganjil: '[NIM] - [Judul]'.
String withNim(String title) => '$kNim - $title';

/// Mencantumkan NIM pada deskripsi (aturan Ganjil untuk data POST).
String appendNim(String text) =>
    text.contains(kNim) ? text : '$text [NIM: $kNim]';
