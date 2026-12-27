# Spesifikasi Produk: Tenur (MVP V1)

## Problem Statement

Banyak orang merasa bersalah saat membeli barang mahal yang berkualitas tinggi (seperti HP flagship, kursi ergonomis, kasur, atau sepatu kulit), lalu akhirnya memilih barang murah yang cepat rusak dan harus dibeli berulang kali—yang secara total justru lebih boros. Di sisi lain, kalkulator *cost-per-day* biasa punya dua kelemahan besar: (1) hanya membagi harga dengan hari tanpa membuktikan kapan barang mahal benar-benar "menang" dibanding membeli barang murah berulang kali, dan (2) mudah berubah menjadi alat pembenaran belanja impulsif (*copium*) karena tidak memperlihatkan akumulasi beban komitmen maupun konsekuensi jika barang dijual/diganti sebelum target durasi tercapai.

## Solution

**Tenur** adalah aplikasi mobile *local-first* (Android-first) untuk melacak komitmen pemakaian jangka panjang barang-barang mahal/tahan lama (*Buy It For Life*). Tenur menghitung nilai barang dalam dua lapisan—*cost-per-day* berjalan dan titik *break-even* nyata melawan skenario beli barang murah berulang—sekaligus memasang rem realitas berupa *total daily burn rate* portofolio, mode simulasi "Cek Sebelum Beli", aturan *resale* berbasis realisasi, serta catatan *broken commitment* yang adil. Untuk menjaga retensi tanpa membebani pengguna dengan *logging* manual, Tenur bekerja secara pasif melalui *home screen widget* dan notifikasi *milestone* lokal.

## User Stories

1. Sebagai pengguna baru, saya ingin langsung memakai Tenur tanpa wajib membuat akun atau login, agar saya bisa mencatat barang pertama dalam hitungan detik dengan privasi penuh di perangkat sendiri.
2. Sebagai pengguna, saya ingin menambahkan barang mahal dengan memilih kategori *preset* (misalnya Gadget, Furnitur, Fashion, Gear Hobi), agar durasi komitmen dan pembanding barang murahnya terisi otomatis secara realistis.
3. Sebagai pengguna, saya ingin bisa mengubah durasi komitmen dan angka pembanding barang murah secara manual saat menambah atau mengedit barang, agar perhitungan sesuai dengan realitas pilihan saya.
4. Sebagai pengguna yang membeli barang secara mencicil, saya ingin memasukkan biaya bunga atau biaya admin cicilan secara opsional saat input barang, agar Total Cost of Ownership (TCO) mencerminkan biaya riil tanpa membuat aplikasi berubah menjadi pelacak tagihan cicilan.
5. Sebagai pengguna, saya ingin melihat *cost-per-day* berjalan setiap barang yang otomatis menurun setiap hari, agar saya merasakan progres nyata dari komitmen pemakaian saya.
6. Sebagai pengguna, saya ingin melihat titik *break-even* (tanggal & sisa hari) kapan barang saya resmi lebih hemat dibanding skenario beli barang murah berulang kali, agar saya punya target "menang" yang konkret.
7. Sebagai pengguna, saya ingin melihat status **Zona Bonus** dan estimasi total penghematan begitu barang melewati titik *break-even* atau target komitmen, agar saya termotivasi mempertahankan barang lebih lama lagi.
8. Sebagai pengguna, saya ingin melihat *total daily burn rate* gabungan dari seluruh barang aktif di bagian atas dashboard, agar saya sadar total beban komitmen harian sebelum tergoda membeli barang mahal baru.
9. Sebagai pengguna, saya ingin melihat "sisa nilai komitmen" pada setiap barang aktif, agar saya tahu berapa nilai yang belum "terbayar" oleh pemakaian jika saya tergoda menggantinya sekarang.
10. Sebagai pengguna yang sedang menimbang pembelian mahal, saya ingin menggunakan mode **Cek Sebelum Beli (Simulasi/Wishlist)**, agar saya bisa melihat lonjakan *total daily burn rate* portofolio dan lama komitmen yang dibutuhkan sebelum transaksi terjadi.
11. Sebagai pengguna di mode Cek Sebelum Beli, saya ingin memasang *cooling-off timer* opsional (misalnya 3, 7, atau 30 hari), agar saya punya jeda tenang untuk menyaring dorongan belanja impulsif.
12. Sebagai pengguna yang akhirnya memutuskan membeli barang dari daftar simulasi, saya ingin mengubahnya menjadi komitmen aktif dengan satu klik, agar saya tidak perlu mengetik ulang semua datanya.
13. Sebagai pengguna, saya ingin mencatat biaya perawatan/servis (seperti ganti baterai HP atau *resole* sepatu) pada barang aktif kapan saja, agar biaya tersebut langsung menambah TCO dan memperbarui *cost-per-day* serta titik *break-even* secara jujur.
14. Sebagai pengguna, saya tidak diperbolehkan memasukkan estimasi harga jual kembali di awal komitmen, agar saya tidak memakai angan-angan *resale value* sebagai pembenaran belanja.
15. Sebagai pengguna yang menuntaskan durasi komitmen, saya ingin menandai barang sebagai **Tuntas / Zona Bonus** (atau terus memakainya di zona bonus), agar pencapaian disiplin saya tercatat.
16. Sebagai pengguna yang mengganti atau menjual barang sebelum target karena bosan atau ingin *upgrade*, saya ingin menutup barang dengan status **Putus Dini – Ganti/Bosan** dan memasukkan harga jual realisasi (jika ada), agar sistem mencatat biaya riil bersih sekaligus menyimpannya ke rekam jejak *broken commitment* beserta sisa rugi komitmen.
17. Sebagai pengguna yang barangnya rusak total atau hilang di luar kendali, saya ingin menutup barang dengan status **Putus Dini – Rusak/Hilang**, agar biaya riilnya tetap dihitung sampai hari terakhir tanpa menjatuhkan skor disiplin komitmen saya.
18. Sebagai pengguna, saya ingin melihat ringkasan rekam jejak komitmen (jumlah tuntas vs. *broken commitment* dan total biaya riil), agar saya bisa mengevaluasi kejujuran disiplin *buy it for life* saya dari waktu ke waktu.
19. Sebagai pengguna Android, saya ingin memasang *home screen widget* yang menampilkan barang pilihan (atau ringkasan portofolio) berisi *cost-per-day* dan *progress bar* menuju *break-even*, agar saya mendapat dorongan pasif setiap hari tanpa harus membuka aplikasi.
20. Sebagai pengguna, saya ingin menerima notifikasi lokal saat barang mencapai *milestone* penting (50% komitmen, resmi *break-even*, dan masuk Zona Bonus / tuntas target), agar ada momen perayaan yang membawa saya kembali membuka aplikasi.
21. Sebagai pengguna yang menyimpan data secara lokal, saya ingin mengekspor seluruh data portofolio dan riwayat ke file JSON serta mengimpornya kembali, agar data saya aman saat ganti HP atau *reinstall* aplikasi.
22. Sebagai pengguna, saya ingin tampilan kartu barang dan dashboard bersih dengan hierarki visual yang jelas (progres positif sebagai hero, *reality check* sebagai pengingat sekunder), agar aplikasi terasa menenangkan sekaligus jujur.

## Implementation Decisions

### 1. Arsitektur & Stack Mobile (Flutter, Android-First, Local-First)
- **Keputusan**: Membangun aplikasi mobile *cross-platform* menggunakan **Flutter (stable)** dengan target rilis & *dogfooding* **Android-first** dan arsitektur **local-first** (offline penuh, tanpa backend dan tanpa login wajib). Stack inti yang dikunci untuk V1:
  - **Database Lokal**: `drift` (SQLite *type-safe*, migrasi skema, dan *reactive streams*).
  - **State Management & DI**: `riverpod` (memudahkan injeksi `Clock` dan *in-memory repository* pada *seam* pengujian).
  - **Home Screen Widget**: `home_widget` + `workmanager` (sinkronisasi *snapshot* dan pembaruan otomatis harian di Android).
  - **Notifikasi Lokal**: `flutter_local_notifications` + `timezone` (penjadwalan *offline* untuk *milestone* & *cooling-off timer*).
  - **Backup JSON & Navigasi**: `file_picker`, `share_plus`, `go_router`, dan `intl` (format Rupiah & tanggal lokal).
- **Dampak**: Nol biaya server, performa UI 120Hz mulus secara *offline*, integrasi *home screen widget* Android lebih stabil tanpa *bridge* tambahan, pengujian domain Dart berjalan instan, dan kode tetap siap dikompilasi ke iOS pada fase berikutnya.

### 2. Modul Domain Perhitungan (`TenurValuationEngine`)
- **Keputusan**: Memisahkan seluruh rumus finansial dan status siklus hidup ke satu modul domain murni (*pure, stateless, deterministic*) yang menerima data barang + tanggal acuan (`asOfDate`) dan mengembalikan seluruh metrik turunan:
  - `effectiveTco = purchasePrice + financingFee + sum(maintenanceLogs.amount)`
  - `daysOwned = max(1, daysBetween(purchaseDate, effectiveEndDate))` (dengan `effectiveEndDate = retiredAt ?? asOfDate`)
  - `currentCostPerDay = effectiveTco / daysOwned`
  - `targetCostPerDay = effectiveTco / targetDays`
  - `cheapDailyRate = benchmarkPrice / benchmarkLifespanDays`
  - `breakEvenDays = ceil(effectiveTco / cheapDailyRate)`
  - `bonusSavings = max(0, (daysOwned * cheapDailyRate) - effectiveTco)`
  - `remainingCommitmentValue = max(0, effectiveTco - (daysOwned * targetCostPerDay))` (khusus barang aktif)
  - `realizedNetCost = max(0, effectiveTco - realizedResaleValue)` (hanya dihitung saat status pensiun)
- **Dampak**: Angka di dashboard, halaman detail, mode simulasi, *widget*, dan notifikasi *milestone* dijamin 100% konsisten karena berasal dari satu sumber kebenaran matematis; perubahan aturan rumus cukup dilakukan di satu tempat.

### 3. Skema Data Inti & Siklus Hidup 3-Status
- **Keputusan**: Menyimpan entitas utama `Item`, `MaintenanceEntry`, `CategoryPreset`, dan `MilestoneEvent`. Status `Item` berbentuk *state machine* eksplisit:
  - `simulating` (mode Cek Sebelum Beli, boleh punya `coolingOffUntil`) → bisa dikonversi 1-klik ke `active` (mengisi `purchaseDate`) atau dihapus.
  - `active` → otomatis menampilkan fase `progress`, `break_even_reached`, atau `bonus_zone` berdasarkan `asOfDate`.
  - Status penutupan (terminal): `retired_completed` (Tuntas / Zona Bonus), `retired_broken_upgrade` (Putus Dini – Ganti/Bosan, menyimpan `realizedResaleValue` dan `commitmentLossAtRetirement`), serta `retired_force_majeure` (Putus Dini – Rusak/Hilang, menyimpan `realizedResaleValue` tanpa penalti skor disiplin).
- **Dampak**: Mencegah data korup (misalnya *resale value* bocor ke barang yang masih aktif) dan membuat perhitungan skor disiplin tetap adil antara kegagalan impulsif vs. musibah.

### 4. Sistem Preset Kategori & Override Pembanding Murah
- **Keputusan**: Menyediakan tabel *preset* bawaan untuk kategori umum (Gadget/HP, Laptop/Elektronik Kerja, Furnitur/Kasur, Fashion/Sepatu, Gear Hobi, Lainnya) yang otomatis mengisi rekomendasi durasi komitmen dan rasio/angka pembanding alternatif murah, dengan *flag* `isBenchmarkCustom` jika pengguna mengubahnya manual.
- **Dampak**: Memangkas friksi input barang baru di bawah 30 detik sehingga pengguna tidak malas mencatat, sambil tetap memberi kendali penuh bagi pengguna yang ingin membandingkan barang spesifik.

### 5. Hierarki Dashboard & Modul Simulasi ("Cek Sebelum Beli")
- **Keputusan**:
  - **Dashboard Portofolio**: Header menampilkan *Total Daily Burn Rate* aktif + ringkasan disiplin (Tuntas vs. *Broken Commitment*); daftar kartu barang menonjolkan *cost-per-day* berjalan + *progress bar* menuju target & titik *break-even* sebagai elemen hero, sedangkan sisa nilai komitmen tampil sebagai detail sekunder.
  - **Simulator**: Menggunakan `TenurValuationEngine` yang sama untuk menghitung *delta* kenaikan *total daily burn rate* portofolio (*sebelum vs. sesudah beli*), estimasi tanggal *break-even*, dan pengingat *cooling-off timer* lokal.
- **Dampak**: Menjaga keseimbangan psikologis—tampilan harian tetap memotivasi pengguna mempertahankan barang, tetapi keputusan belanja baru selalu melewati rem realitas yang terukur.

### 6. Modul Retensi Pasif (Android Home Screen Widget & Local Milestone Scheduler)
- **Keputusan**:
  - **Home Screen Widget**: Menyediakan minimal 2 ukuran widget Android (1 barang *pinned* dan ringkasan portofolio) yang disinkronkan melalui *shared local snapshot* setiap kali data berubah dan diperbarui otomatis 1x sehari pada pergantian tanggal lokal.
  - **Milestone Notifications**: Penjadwal notifikasi lokal (*offline*) yang otomatis menghitung ulang tanggal pemicu (50% komitmen, tanggal `breakEvenDays`, tanggal `targetDays`, serta akhir *cooling-off timer*) setiap kali barang ditambah, diedit, ditambah log *maintenance*, atau dipensiunkan.
- **Dampak**: Mengatasi masalah retensi terbesar aplikasi *cost-per-day* tanpa perlu *push notification server*, sekaligus memastikan jadwal notifikasi selalu akurat ketika biaya servis menggeser tanggal *break-even*.

### 7. Modul Backup Portabel (`BackupSerializer`)
- **Keputusan**: Export/import seluruh database ke satu file JSON berversi (`schemaVersion: 1`) dengan validasi integritas sebelum menimpa/menggabungkan data lokal.
- **Dampak**: Menghilangkan rasa takut kehilangan data pada aplikasi *local-first* tanpa harus membangun infrastruktur autentikasi dan *cloud sync* di V1.

## Testing Decisions

- **Prinsip Pengujian**: Pengujian hanya memverifikasi **perilaku eksternal yang dapat diamati** (keluaran metrik, transisi status, isi portofolio, dan hasil ekspor/impor)—bukan detail internal penyimpanan atau struktur *widget tree* yang rapuh.
- **Seam Pengujian Utama (Minimal Seam)**:
  1. **Seam Domain + Repository (`TenurAppService`)** — satu *seam* tertinggi di bawah UI yang menyuntikkan `Clock` (tanggal acuan terkontrol) dan penyimpanan lokal *in-memory*. Lewat *seam* ini seluruh alur bisnis diuji: input + preset, perhitungan 2 lapis *break-even*, penambahan log *maintenance* yang menggeser tanggal impas, simulasi + konversi 1-klik, penutupan 3-status + realisasi *resale*, perhitungan *daily burn rate* & skor disiplin, penjadwalan ulang *milestone*, serta *round-trip* backup JSON.
  2. **Seam Integrasi UI Kritis** — *smoke test* alur pengguna utama di level layar (tambah barang → cek dashboard → simulasi → pensiunkan barang) untuk memastikan *binding* angka dan interaksi berjalan mulus tanpa *crash*.
- **Prior Art**: Proyek *greenfield* di `D:\project\tenur`; *seam* `TenurAppService` dengan `Clock` terkontrol menjadi standar pengujian sejak awal.

## Out of Scope

- Sinkronisasi *cloud*, sistem akun/login, dan kolaborasi multi-perangkat (V2).
- Pemindaian struk belanja otomatis / OCR (V2).
- Pelacakan *cost-per-use* berbasis tap manual per pemakaian (V2).
- Generator kartu *achievement* untuk dibagikan ke media sosial (V2).
- Modul jadwal cicilan bulanan, *cashflow*, atau *budgeting* harian (di luar fokus nilai guna barang).
- Konversi multi-mata uang otomatis berbasis kurs *live* (V1 menggunakan satu mata uang lokal/IDR).
- Rilis resmi App Store iOS pada V1 (fokus *dogfooding* & stabilitas Android terlebih dulu).

## Further Notes

### Tabel Preset Kategori Awal (Referensi V1)
| Kategori | Default Komitmen | Default Pembanding Murah | Siklus Ganti Murah |
| :--- | :--- | :--- | :--- |
| Gadget / HP | 4–5 tahun | ~35% harga beli | 1,5–2 tahun |
| Laptop / Kerja | 5 tahun | ~45% harga beli | 2,5 tahun |
| Furnitur / Kasur | 8–10 tahun | ~30% harga beli | 3 tahun |
| Fashion / Sepatu | 5 tahun | ~25% harga beli | 1 tahun |
| Gear Hobi | 5 tahun | ~35% harga beli | 2 tahun |
