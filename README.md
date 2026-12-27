# Tenur

Tenur adalah aplikasi Android *local-first* untuk membantu mencatat komitmen pemakaian barang tahan lama. Aplikasi menghitung *cost-per-day*, titik *break-even* terhadap barang murah, Zona Bonus, beban harian portofolio, simulasi sebelum membeli, riwayat pensiun barang, notifikasi milestone, widget layar utama, serta backup JSON tanpa akun atau server.

## Teknologi

- Flutter stable dengan target utama Android
- Drift dan SQLite untuk penyimpanan lokal
- Riverpod untuk injeksi dependensi dan state
- GoRouter untuk navigasi
- Home Widget dan Workmanager untuk widget serta refresh harian
- Flutter Local Notifications dan timezone untuk milestone offline
- File Picker dan Share Plus untuk backup portabel

## Menyiapkan proyek

Pastikan Flutter tersedia pada PATH, lalu jalankan:

```bash
flutter pub get
dart run build_runner build --delete-conflicting-outputs
flutter analyze
flutter test
```

Untuk membuat APK debug Android:

```bash
flutter build apk --debug
```

Artefak APK berada di `build/app/outputs/flutter-apk/app-debug.apk`.

## Menjalankan

Hubungkan emulator atau perangkat Android, aktifkan USB debugging, kemudian jalankan:

```bash
flutter run
```

Seluruh data disimpan di perangkat. Ekspor backup dari layar Pengaturan & Backup sebelum mengganti perangkat atau memasang ulang aplikasi.

## Cakupan V1

V1 tidak menyediakan akun, sinkronisasi cloud, OCR struk, pelacakan jumlah pemakaian, jadwal cicilan bulanan, atau konversi mata uang live. Harga dan biaya menggunakan IDR.

## Prasyarat Android

Build Android memerlukan JDK 11 atau lebih baru. Pada lingkungan ini build diverifikasi dengan JDK 17 dan Android SDK compile 33.
