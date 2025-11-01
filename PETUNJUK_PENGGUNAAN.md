# HexoCar - Aplikasi Jual Mobil

## 📱 Tentang Aplikasi

**HexoCar** adalah aplikasi jual mobil modern yang dibuat sebagai Tugas Akhir Mata Kuliah Pemrograman Aplikasi Mobile. Aplikasi ini menyediakan halaman profil yang lengkap dengan tampilan yang simple dan modern.

## ✨ Fitur Halaman Profil

1. **Foto Profil** - Foto profil pengguna yang diambil dari assets
2. **Informasi Pribadi** - Menampilkan data lengkap pengguna:
   - Nama Lengkap
   - NIM
   - Program Studi
   - Email
   - Nomor Telepon
3. **Saran dan Kesan** - Form untuk memberikan saran dan kesan mata kuliah mobile
4. **Menu Pengaturan** - Pengaturan aplikasi
5. **Menu Bantuan** - Panduan penggunaan aplikasi
6. **Tentang Aplikasi** - Informasi tentang HexoCar
7. **Tombol Keluar** - Logout dari aplikasi dengan konfirmasi

## 🎨 Desain

- **Warna Utama**: Gradient biru (#2193b0 - #6dd5ed)
- **Gaya**: Modern, minimalis, dan user-friendly
- **Komponen**: Material Design 3 dengan sentuhan custom

## 📁 Struktur Folder

```
lib/
├── main.dart                    # Entry point aplikasi
└── halaman/
    └── halaman_profil.dart     # Halaman profil pengguna

assets/
└── gambar/
    └── foto_profil.png         # Foto profil (tambahkan file ini)
```

## 🚀 Cara Menjalankan

### 1. Persiapan Foto Profil

Tambahkan foto profil Anda ke folder `assets/gambar/` dengan nama `foto_profil.png`. 

Jika Anda tidak memiliki foto, aplikasi akan menampilkan icon person sebagai placeholder.

### 2. Install Dependencies

```bash
flutter pub get
```

### 3. Jalankan Aplikasi

```bash
flutter run
```

Atau tekan **F5** di VS Code untuk menjalankan dalam mode debug.

## 📝 Cara Menggunakan

### Mengisi Informasi Profil

1. Buka file `lib/halaman/halaman_profil.dart`
2. Cari bagian `_buildKartuInformasi`
3. Edit nilai pada setiap `_buildItemInformasi`:

```dart
_buildItemInformasi(
  Icons.person_outline,
  'Nama Lengkap',
  'Nama Anda',  // Ganti dengan nama Anda
  const Color(0xFF2193b0),
),
```

### Memberikan Saran dan Kesan

1. Tap menu **"Saran dan Kesan"**
2. Isi form kesan di mata kuliah mobile
3. Isi form saran untuk mata kuliah
4. Tap tombol **"Kirim"**

### Keluar dari Aplikasi

1. Scroll ke bawah
2. Tap tombol **"Keluar"** (merah)
3. Konfirmasi keluar

## 🛠️ Kustomisasi

### Mengubah Warna Tema

Edit file `lib/main.dart`:

```dart
colorScheme: ColorScheme.fromSeed(
  seedColor: const Color(0xFF2193b0),  // Ganti warna di sini
  primary: const Color(0xFF2193b0),
  secondary: const Color(0xFF6dd5ed),
),
```

### Menambah Menu Baru

Edit file `lib/halaman/halaman_profil.dart`, tambahkan menu di dalam `_buildMenuLainnya`:

```dart
_buildItemMenu(
  context,
  Icons.icon_baru,           // Icon
  'Judul Menu',              // Judul
  'Deskripsi menu',          // Deskripsi
  const Color(0xFF4ECDC4),   // Warna
  () {
    // Aksi ketika menu di-tap
  },
),
```

## 📱 Screenshot

Aplikasi menampilkan:
- Header dengan gradient biru yang menarik
- Foto profil dengan shadow effect
- Kartu informasi dengan icon berwarna
- Menu dengan icon dan deskripsi
- Tombol logout dengan gradient merah

## 🔧 Troubleshooting

### Foto profil tidak muncul
- Pastikan file `foto_profil.png` ada di folder `assets/gambar/`
- Jalankan `flutter pub get` setelah menambah assets
- Restart aplikasi (hot restart, bukan hot reload)

### Error saat build
- Jalankan `flutter clean`
- Jalankan `flutter pub get`
- Jalankan `flutter run` lagi

## 📞 Kontak

Untuk pertanyaan atau bantuan, silakan hubungi melalui menu **"Saran dan Kesan"** di aplikasi.

---

**© 2025 HexoCar - Tugas Akhir Pemrograman Aplikasi Mobile**
