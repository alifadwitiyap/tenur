# DESIGN.md — Tenur

Panduan sistem desain visual, tipografi, tata letak, *motion*, dan *widget* untuk **Tenur** (Flutter, Android-first, *local-first*). Dokumen ini menjadi acuan tunggal bagi seluruh implementasi UI V1.

---

## 1. Filosofi Desain: *Warm Tactile Ledger*

Tenur bukan aplikasi *fintech* yang ramai atau penuh gimik gamifikasi. Tenur dirancang seperti **instrumen pengukur jangka panjang dan buku catatan *Buy It For Life***—tenang, presisi, jujur, dan terasa enak dipakai bertahun-tahun.

### Prinsip Utama
1. **Angka sebagai Hero**: *Cost-per-day*, progres menuju *break-even*, dan *daily burn rate* harus terbaca dalam 1 detik tanpa perlu mencari-cari.
2. **Motivasi di Depan, Realitas di Pinggir**: Kartu barang menonjolkan progres positif (*cost-per-day* yang terus turun & garis *break-even*), sementara rem realitas (*total daily burn rate* gabungan dan *sisa nilai komitmen*) hadir tenang di header dan detail—tegas tapi tidak menghakimi.
3. **Permukaan Taktil, Bukan Dekoratif**: Gunakan perbedaan *tone* permukaan (*warm paper / warm charcoal*) dan *hairline border* `1dp` alih-alih *drop shadow* tebal atau gradasi warna.
4. **Hemat Elemen**: Setiap komponen visual wajib punya fungsi informasional. Jika tidak membantu keputusan komitmen atau pembacaan angka, hapus.

### Anti-Pola (Dilarang di Tenur)
- Tidak ada gradasi ungu/neon generik atau *glassmorphism* berlebihan.
- Tidak ada *confetti* meledak atau lencana gamifikasi ramai di setiap aksi.
- Tidak ada grafik rumit yang memaksa pengguna memutar layar atau menebak sumbu.
- Tidak ada animasi lambat pada aksi frekuensi tinggi (pindah tab, input angka, pilih *preset*).

---

## 2. Sistem Warna Semantik (Light & Dark Mode)

Tema otomatis mengikuti pengaturan sistem Android (*System Default*) dengan opsi manual (*Terang / Gelap*) di Pengaturan. Seluruh warna teks di atas permukaan wajib memenuhi kontras minimal **WCAG AA (4.5:1 untuk teks, 3:1 untuk komponen/angka besar)**.

### Token Warna

| Token | Light Mode (*Warm Paper*) | Dark Mode (*Warm Charcoal*) | Fungsi |
| :--- | :--- | :--- | :--- |
| `bgCanvas` | `#F7F5F0` | `#141311` | Latar belakang utama layar |
| `bgSurface` | `#FFFFFF` | `#1E1C19` | Kartu barang, modal, *bottom sheet* |
| `bgSurfaceSubtle` | `#EFECE6` | `#272420` | Area sekunder, input field, *track* progress bar |
| `borderHairline` | `#E2DDD5` | `#332F2A` | Garis pemisah tipis `1dp` pada kartu & daftar |
| `inkPrimary` | `#1C1917` | `#F4F1EA` | Judul, nama barang, angka hero |
| `inkSecondary` | `#57534E` | `#B5AFA6` | Label metrik, subjudul, tanggal |
| `inkMuted` | `#8C857B` | `#7E7870` | Placeholder, catatan kaki, metadata ringan |
| `accentPine` | `#2D5A43` | `#4E9470` | Progres komitmen aktif, CTA utama |
| `accentPineSoft` | `#E6F0EB` | `#1E3328` | Latar *pill* / *badge* status aktif |
| `accentBrass` | `#B47B2B` | `#DDA148` | Titik *Break-Even* tercapai & **Zona Bonus** |
| `accentBrassSoft` | `#F7EFE1` | `#362916` | Latar *pill* Zona Bonus & penghematan |
| `accentTerracotta` | `#B84A39` | `#DF6D5B` | Rem realitas (lonjakan *burn rate*), *Putus Dini – Ganti/Bosan* |
| `accentTerracottaSoft` | `#F8E9E6` | `#381E1A` | Latar peringatan *broken commitment* |
| `accentSlate` | `#64748B` | `#94A3B8` | Status netral *Putus Dini – Rusak/Hilang* (tanpa penalti) |

---

## 3. Tipografi & Format Angka

### Pasangan Font
- **UI & Narasi**: **`Plus Jakarta Sans`** — bersih, hangat, dan sangat terbaca untuk bahasa Indonesia.
- **Angka Metrik & Instrumen**: **`IBM Plex Mono`** dengan `FontFeature.tabularFigures()` wajib aktif — agar angka tidak bergeser horizontal dan terasa presisi seperti argo/instrumen ukur.

### Skala Tipografi (Flutter `TextTheme`)

| Gaya | Font | Ukuran / Line Height | Weight | Penggunaan |
| :--- | :--- | :--- | :--- | :--- |
| `metricHero` | IBM Plex Mono | `28sp / 32sp` | SemiBold (600) | Angka *cost-per-day* di halaman detail & *burn rate* header |
| `metricCard` | IBM Plex Mono | `20sp / 24sp` | SemiBold (600) | Angka *cost-per-day* pada kartu barang |
| `metricBadge` | IBM Plex Mono | `12sp / 16sp` | Medium (500) | Penghitung hari (`Hari ke-412 / 1.825`), persentase, *badge* |
| `titlePage` | Plus Jakarta Sans | `22sp / 28sp` | Bold (700) | Judul layar (*Portofolio*, *Simulasi*, *Riwayat*) |
| `titleCard` | Plus Jakarta Sans | `16sp / 22sp` | SemiBold (600) | Nama barang & judul bagian |
| `body` | Plus Jakarta Sans | `14sp / 20sp` | Regular (400) | Deskripsi, catatan servis, teks penjelasan |
| `caption` | Plus Jakarta Sans | `12sp / 16sp` | Medium (500) | Label input, *reality check* sekunder |

### Aturan Format Angka & Bahasa (ID)
- **Mata Uang Penuh**: `Rp 10.958/hari`, `Rp 15.000.000` (pemisah ribuan titik, tanpa desimal `,00`).
- **Mata Uang Ringkas** (hanya di *widget* sempit / *chip* jika > 7 digit): `Rp 15,2 jt`, `Rp 450 rb`.
- **Durasi**: `Hari ke-412 / 1.825`, `14 bln lagi impas`, `Zona Bonus (+Rp 2,1 jt)`.
- **Overflow Guard**: Nama barang dibatasi `maxLines: 1` + `TextOverflow.ellipsis` pada kartu ringkas; angka metrik menggunakan `FittedBox(fit: BoxFit.scaleDown)` pada ruang sempit agar tidak pernah *wrap* patah pada nominal Rp 100 juta+.

---

## 4. Grid, Spasi, Radius & Elevasi

- **Grid Dasar**: kelipatan `4dp` (`4, 8, 12, 16, 20, 24, 32`).
- **Margin Horizontal Layar**: `16dp`.
- **Padding Internal Kartu**: `16dp`.
- **Jarak Antar Kartu**: `12dp`.
- **Border Radius**:
  - Kartu utama & *bottom sheet* container: `14dp` (sheet top radius `20dp`).
  - Tombol & *input field*: `10dp`.
  - *Pill / badge / progress bar*: `999dp` (*full rounded*).
- **Elevasi**: `0dp` (datar) dengan `Border.all(color: borderHairline, width: 1)`. Gunakan elevasi halus (`elevation: 2`) hanya pada FAB utama atau *bottom bar* jika diperlukan untuk pemisahan latar.
- **Target Sentuh Minimum**: `48x48dp` untuk semua tombol, ikon header, dan *chip* interaktif.

---

## 5. Struktur Navigasi & Anatomi Layar (V1)

### Navigasi Utama
- **3 Bottom Navigation Tabs**:
  1. **Portofolio** (Daftar barang aktif + ringkasan *daily burn rate*)
  2. **Simulasi** (Mode *"Cek Sebelum Beli"* + *cooling-off timer*)
  3. **Riwayat** (Barang tuntas, *putus dini*, dan skor disiplin)
- **Header Utility**: Ikon *gear* di pojok kanan atas layar utama menuju **Pengaturan & Backup JSON**.
- **Primary Action (FAB)**: Satu tombol tambah (`+ Tambah Barang`) di tab *Portofolio* (otomatis berlabel `+ Simulasi Baru` saat berada di tab *Simulasi*).

### Anatomi 5 Layar Inti

#### A. Tab Portofolio (Dashboard)
1. **Header Ringkasan (Reality Check Bar)** — kartu datar `bgSurfaceSubtle`:
   - Kiri: Label `Total Daily Burn Rate` + angka `metricHero` (`Rp 24.500/hari` dari X barang aktif).
   - Kanan: *Pill* ringkas skor disiplin (`4 Tuntas · 1 Putus`).
2. **Daftar Kartu Barang Aktif**:
   - Baris 1: Nama barang (`titleCard`) + *pill* kategori atau status (`Zona Bonus` dalam `accentBrassSoft` jika sudah lewat titik impas).
   - Baris 2 (Hero): `Rp 10.958/hari` (`metricCard`, `inkPrimary`) + target di sampingnya (`→ target Rp 8.219/hari`, `inkSecondary`).
   - Baris 3 (**Dual-Marker Progress Bar**): Batang progres horizontal tinggi `8dp` berisi:
     - Isi progres: `accentPine` (berubah ke `accentBrass` begitu melewati titik *break-even*).
     - **Penanda Titik Impas (*Break-Even Tick*)**: garis vertikal tipis `2dp` di posisi `breakEvenDays / targetDays` (jika *break-even* terjadi sebelum target selesai), lengkap dengan keterangan 1 baris di bawahnya: `Hari ke-412 / 1.825 · 14 bln lagi impas`.
   - Baris 4 (Sekunder): `Sisa komitmen Rp 11,6 jt` (`caption`, `inkMuted`).
3. **Empty State**: Pesan singkat membumi (*"Belum ada barang aktif. Catat satu barang mahal yang ingin kamu pakai sampai tuntas."*) + tombol `accentPine`.

#### B. Detail Barang
- **Blok Hero**: *Cost-per-day* berjalan (`metricHero`), status fase (*Aktif / Impas / Zona Bonus*), dan *Dual-Marker Progress Bar* ukuran penuh.
- **Kartu Perbandingan 2 Lapis**:
  - Sisi A (*Komitmen Kamu*): TCO Efektif (`Harga + Bunga + Servis`) & *cost-per-day* saat ini vs. target.
  - Sisi B (*Lawan Barang Murah*): Skenario pembanding (`Rp 5 jt tiap 2 thn`) → tanggal & sisa hari resmi impas, atau total `Zona Bonus (+Rp X)` jika sudah lewat.
- **Log Perawatan (*Maintenance*)**: Daftar kronologis biaya servis/ganti baterai + tombol `+ Catat Servis` (langsung memicu hitung ulang TCO & menggeser tanggal impas secara transparan).
- **Aksi Penutupan (Bawah)**: Tombol sekunder `Pensiunkan / Tutup Barang` yang membuka *bottom sheet* **3-Status**:
  1. `Tuntas / Zona Bonus` (`accentBrass`)
  2. `Putus Dini – Ganti/Bosan` (`accentTerracotta` — menampilkan *preview* sisa rugi komitmen & catatan masuk *broken commitment*)
  3. `Putus Dini – Rusak/Hilang` (`accentSlate` — tanpa penalti disiplin)
  - Field opsional `Harga Jual / Trade-in Realisasi (Rp)` **hanya muncul di modal penutupan ini**.

#### C. Tab Simulasi ("Cek Sebelum Beli")
- **Banner Dampak Portofolio** di paling atas: menampilkan simulasi lonjakan *burn rate* saat memilih item wishlist, misal: `Burn rate harian: Rp 24.500 → Rp 35.458/hari (+44%)` dengan *highlight* `accentTerracotta` jika kenaikan signifikan.
- **Kartu Simulasi**: Nama barang incaran, harga, target komitmen, estimasi tanggal *break-even*, dan *pill* sisa waktu *cooling-off timer* (jika diaktifkan).
- **Aksi Kartu**: Tombol utama `Jadi Beli → Aktifkan` (konversi 1-klik ke Portofolio aktif dengan tanggal hari ini) dan tombol hapus.

#### D. Form Tambah Barang / Simulasi (< 30 Detik)
- **Preset Kategori** berupa *horizontal scrollable chips* di paling atas (`Gadget/HP`, `Laptop`, `Furnitur`, `Fashion`, `Gear Hobi`, `Lainnya`). Memilih *chip* langsung mengisi default durasi komitmen & pembanding murah.
- **Input Wajib (3 Field saja)**: Nama barang, Harga beli (`Rp`), dan Durasi komitmen (slider/stepper tahun).
- **Bagian Opsional (Terlipat / Accordion)**:
  - `Bunga / Biaya Admin Cicilan (Rp)`
  - `Pembanding Barang Murah` (menampilkan ringkasan preset, misal *"Otomatis: Rp 5,2 jt tiap 2 thn — Ubah"*).
  - `Cooling-off Timer` (khusus mode Simulasi: *Tanpa jeda / 3 hari / 7 hari / 30 hari*).

#### E. Tab Riwayat (Arsip & Disiplin)
- **Kartu Skor Disiplin**: Menampilkan angka `Tuntas`, `Putus Dini (Ganti/Bosan)`, dan `Rusak/Hilang` secara terpisah agar pengguna melihat rekam jejak jujur tanpa merasa dihukum atas musibah.
- **Daftar Barang Arsip**: Menampilkan `Biaya Riil Bersih` (`realizedNetCost`), *cost-per-day* final, durasi aktual terpakai, serta badge status 3-warna.

---

## 6. Spesifikasi Android Home Screen Widget

Widget harus terbaca dalam **1 detik**, mengikuti tema sistem (Light/Dark) secara otomatis, dan menggunakan sudut membulat konsisten dengan Android 12+ (`16dp`–`20dp`).

### Ukuran 1: Widget Ringkas (`2x2` — 1 Barang *Pinned*)
Maksimal **3 elemen data**:
1. **Nama Barang** (`maxLines: 1`, `caption` / `12sp`).
2. **Cost-per-day Hero** (`IBM Plex Mono`, `20sp` bold, misal `Rp 10.958/hr`).
3. **Progress Bar + Sisa Hari** (`6dp` bar dalam `accentPine`/`accentBrass` + teks 1 baris `14 bln lagi impas` atau `Zona Bonus`).

### Ukuran 2: Widget Lebar (`4x2` — Portofolio atau Barang *Pinned* Detail)
- **Mode Barang *Pinned***: Nama barang + badge fase, angka *cost-per-day* hero + target, *Dual-Marker Progress Bar*, dan keterangan `Hari ke-412 / 1.825 · Sisa Rp 11,6 jt`.
- **Mode Ringkasan Portofolio**: `Total Burn Rate` (`Rp 24.500/hari`), jumlah barang aktif, dan daftar mini 2 barang terdekat menuju titik *break-even*.

---

## 7. Kontrak Motion & Haptics

Mengikuti prinsip *craft* yang disiplin dan responsif di layar 120Hz Android:

- **Aksi Frekuensi Tinggi (`0ms` / Instan)**: Pindah tab bottom bar, input angka di form, memilih *chip* preset kategori, dan *toggle* accordion tidak boleh memakai animasi tunda atau efek memantul.
- **Transisi State & Modal (`180–240ms`, `Curves.easeOutCubic`)**: Membuka *bottom sheet* penutupan barang, beralih ke halaman Detail, dan pembaruan angka *burn rate* delta di mode Simulasi.
- **Progress Bar (`280ms`, `Curves.easeOutCubic`)**: Hanya beranimasi halus saat pertama kali kartu tampil atau saat nilai TCO berubah setelah mencatat servis.
- **Haptics**:
  - `HapticFeedback.selectionClick()`: saat memilih *preset* kategori atau *stepper* durasi.
  - `HapticFeedback.lightImpact()`: saat konversi 1-klik dari Simulasi → Aktif, atau saat menuntaskan barang ke Riwayat.
- **Momen Milestone**: Ketika barang resmi mencapai *break-even* atau *Zona Bonus*, tampilkan transisi warna halus dari `accentPine` → `accentBrass` disertai *banner* tenang (tanpa animasi layar penuh yang mengganggu).
- **Reduced Motion**: Hormati `MediaQuery.disableAnimations` dengan memotong seluruh durasi transisi menjadi `0ms`.

---

## 8. Aksesibilitas & Ketahanan Edge Case

- **Skala Teks Dinamis**: Seluruh kartu barang menggunakan layout vertikal fleksibel (bukan tinggi tetap/`fixed height`) agar tetap rapi hingga skala font sistem `1.3x`.
- **Nominal Ekstrem**: Uji tampilan dengan barang Rp 500.000 maupun Rp 250.000.000 serta komitmen 1 tahun hingga 20 tahun tanpa *overflow* atau teks terpotong tak terbaca.
- **AMOLED-Friendly Dark Mode**: Menggunakan arang hangat `#141311` (bukan abu-abu pudar) dengan kontras teks tinggi namun tidak menyilaukan mata di malam hari.
