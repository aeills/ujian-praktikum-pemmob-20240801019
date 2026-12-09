# Ujian Praktikum Pemrograman Mobile - Campus Events

| Data | Isi |
|---|---|
| Nama Lengkap | **Ellisa Bertua Sintauli sitorus** |
| NIM | **20240801019** |
| Kategori NIM | **Ganjil** |
| Kelas | **ISI KELAS** |
| Paket Soal | **Paket 4 - Pendaftaran Kegiatan Kampus (Campus Events)** |

## Ketentuan NIM Ganjil yang Diterapkan

| Aspek | Implementasi |
|---|---|
| AppBar | `[NIM] - [Judul]`, contoh `20240801019 - Campus Events` |
| Layout daftar | `ListView` |
| Tema utama | Hijau / Teal (`Colors.teal`), mendukung Light / Dark Mode |
| Bahasa default | Inggris (`en`), bisa diganti ke Indonesia (`id`) |
| Data POST | NIM dicantumkan pada **deskripsi** (`... [NIM: 20240801019]`) |

## 5 Halaman Inti

1. **Splash / Onboarding** - identitas NIM + tombol masuk portal
2. **Daftar Kegiatan** (ListView) - tombol hapus (HTTP DELETE) di tiap item
3. **Detail Kegiatan & Form Pendaftaran** - validasi nama, ambil koordinat LBS saat menekan Daftar
4. **Ringkasan Kegiatan Diikuti** - lokasi pendaftaran + tombol batalkan pendaftaran
5. **Profil & Pengaturan** - statistik, bahasa ID/EN, Dark Mode, identitas mahasiswa

Navigasi: `Navigator` named routes (`/`, `/home`), `Navigator.push` (detail), dan `NavigationBar` (halaman 2, 4, 5).

## Fitur Teknis

- **REST API**: GET `posts?_limit=5`, POST `posts`, DELETE `posts/{id}` (JSONPlaceholder)
- **Database**: file lokal `events.json` via `path_provider` (muat lokal dulu, jika kosong GET 5 data lalu simpan)
- **LBS**: `geolocator` dengan fallback koordinat kampus bila izin ditolak
- **i18n**: `app_en.arb` dan `app_id.arb` + generated localization class
- **UX**: validasi input, indikator loading, notifikasi SnackBar

## Screenshot

### Mode Terang, Bahasa Inggris
| Splash | Daftar Kegiatan | Detail & Form | Ringkasan | Profil |
|---|---|---|---|---|
| ![](screenshots/01_splash_light_en.png) | ![](screenshots/02_list_light_en.png) | ![](screenshots/03_detail_light_en.png) | ![](screenshots/04_joined_light_en.png) | ![](screenshots/05_profile_light_en.png) |

### Mode Gelap
| Splash | Daftar Kegiatan | Detail & Form | Ringkasan | Profil |
|---|---|---|---|---|
| ![](screenshots/01_splash_dark.png) | ![](screenshots/02_list_dark.png) | ![](screenshots/03_detail_dark.png) | ![](screenshots/04_joined_dark.png) | ![](screenshots/05_profile_dark.png) |

### Bahasa Indonesia
| Daftar Kegiatan | Detail & Form | Profil |
|---|---|---|
| ![](screenshots/06_list_id.png) | ![](screenshots/07_detail_id.png) | ![](screenshots/08_profile_id.png) |

### Output `flutter test`
![](screenshots/flutter_test_output.png)

## Cara Menjalankan

```bash
flutter pub get
flutter gen-l10n
flutter run
flutter test
flutter build apk --release
```

File APK: `build/app/outputs/flutter-apk/app-release.apk`
(salinan ada di GitHub Releases / folder `release/`).

## Struktur Pengujian

1. `test/event_registration_test.dart` - unit test `EventRegistration.fromJson` dan nilai default
2. `test/registration_summary_test.dart` - unit test hitung kegiatan `isRegistered == true` setelah daftar / batal daftar
3. `test/widget_test.dart` - widget test judul AppBar (memuat NIM) dan validasi form nama mahasiswa
