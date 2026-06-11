# Navigasi 3 Halaman Flutter App (Kasus Daftar Bus)

Aplikasi Flutter ini dibuat untuk memenuhi tugas navigasi 3 halaman dengan alur: **Daftar Bus → Detail Bus → Foto Bus (Ukuran Besar) → Kembali ke Daftar (Pop Until First)**.

Aplikasi ini menggunakan tema default bawaan Flutter SDK dan layout bersih/sederhana (tanpa kustomisasi Card berlebih).

## Struktur Project

```text
navigasi_3_halaman_deni/
├── android/
├── ios/
├── lib/
│   ├── main.dart
│   ├── models/
│   │   └── bus.dart
│   └── pages/
│       ├── bus_list_page.dart
│       ├── bus_detail_page.dart
│       ├── bus_avatar_page.dart
│       └── profile_page.dart
├── pubspec.yaml
└── README.md
```

## Fitur & Implementasi Halaman

### 1. Halaman Pertama: Daftar Bus (`bus_list_page.dart`)
- Menampilkan daftar bus pilihan menggunakan `ListView.builder`.
- Setiap item menggunakan `ListTile` berisi foto bus (`CircleAvatar`), nama bus, PO bus & kelas bus sebagai subtitle, serta ikon chevron (`>`).
- Menyediakan tombol ikon profil di pojok kanan atas `AppBar` untuk masuk ke halaman profil pengembang.

### 2. Halaman Kedua: Detail Bus (`bus_detail_page.dart`)
- Menampilkan informasi lengkap bus yang diketuk: nama bus, PO (Perusahaan Otobus), plat nomor kendaraan, kelas bus, serta deskripsi rute dan fasilitas.
- Menampilkan foto bus ber-Hero animation yang dapat diketuk untuk membuka halaman foto ukuran besar.

### 3. Halaman Ketiga: Foto Bus (`bus_avatar_page.dart`)
- Menampilkan foto bus berukuran besar (memenuhi lebar layar HP).
- Halaman didesain minimalis hanya menampilkan gambar utama tanpa teks nama maupun tombol.

### 4. Halaman Profil Pengembang (`profile_page.dart`)
- Menampilkan info lengkap Anda sebagai pengembang aplikasi (Nama: Deni Trio Saputra, foto profil, NPM, Program Studi, dan email akademik).

---

## Cara Menjalankan Project

1. Masuk ke direktori project:
   ```bash
   cd navigasi_3_halaman_deni
   ```
2. Unduh package dependency:
   ```bash
   flutter pub get
   ```
3. Jalankan aplikasi:
   ```bash
   flutter run
   ```
