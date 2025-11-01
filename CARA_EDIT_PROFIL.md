# 📝 Cara Edit Informasi Profil Anda

## Langkah 1: Edit Data Profil

Buka file `lib/halaman/halaman_profil.dart` dan cari bagian `_buildKartuInformasi`:

### Edit Nama Lengkap
```dart
_buildItemInformasi(
  Icons.person_outline,
  'Nama Lengkap',
  'Ganti dengan Nama Anda',  // 👈 EDIT DI SINI
  const Color(0xFF2193b0),
),
```

### Edit NIM
```dart
_buildItemInformasi(
  Icons.badge_outlined,
  'NIM',
  'Ganti dengan NIM Anda',  // 👈 EDIT DI SINI
  const Color(0xFF6dd5ed),
),
```

### Edit Program Studi
```dart
_buildItemInformasi(
  Icons.school_outlined,
  'Program Studi',
  'Ganti dengan Prodi Anda',  // 👈 EDIT DI SINI
  const Color(0xFF2193b0),
),
```

### Edit Email
```dart
_buildItemInformasi(
  Icons.email_outlined,
  'Email',
  'email.anda@example.com',  // 👈 EDIT DI SINI
  const Color(0xFF6dd5ed),
),
```

### Edit Nomor Telepon
```dart
_buildItemInformasi(
  Icons.phone_outlined,
  'Nomor Telepon',
  '+62 812-XXXX-XXXX',  // 👈 EDIT DI SINI
  const Color(0xFF2193b0),
),
```

## Langkah 2: Tambahkan Foto Profil

1. Siapkan foto Anda (format PNG, ukuran 500x500px)
2. Rename foto menjadi `foto_profil.png`
3. Copy ke folder `assets/gambar/`
4. Save semua perubahan

## Langkah 3: Jalankan Aplikasi

### Menggunakan Terminal
```bash
flutter pub get
flutter run
```

### Menggunakan VS Code
1. Tekan **F5** atau
2. Klik menu **Run > Start Debugging**

## 🎨 Tips Kustomisasi

### Ubah Warna Tema

Edit file `lib/main.dart`:

```dart
colorScheme: ColorScheme.fromSeed(
  seedColor: const Color(0xFF2193b0),  // Warna utama
  primary: const Color(0xFF2193b0),     // Warna primer
  secondary: const Color(0xFF6dd5ed),   // Warna sekunder
),
```

**Contoh warna populer:**
- Biru: `Color(0xFF2193b0)`
- Hijau: `Color(0xFF4CAF50)`
- Ungu: `Color(0xFF9C27B0)`
- Orange: `Color(0xFFFF9800)`
- Merah: `Color(0xFFF44336)`

### Tambah Informasi Baru

Di dalam method `_buildKartuInformasi`, tambahkan:

```dart
_buildGarisPemisah(),  // Garis pembatas
_buildItemInformasi(
  Icons.home_outlined,           // Icon yang Anda inginkan
  'Alamat',                      // Label
  'Jl. Contoh No. 123',         // Isi data
  const Color(0xFF6dd5ed),       // Warna icon
),
```

**Icon yang bisa digunakan:**
- `Icons.location_on` - Lokasi
- `Icons.cake` - Tanggal lahir
- `Icons.work` - Pekerjaan
- `Icons.language` - Website
- `Icons.favorite` - Hobi
- Dan masih banyak lagi di [Material Icons](https://fonts.google.com/icons)

## 🚀 Fitur yang Bisa Dikembangkan

1. **Edit Profil** - Tambah halaman untuk edit data profil
2. **Ganti Foto** - Ambil foto dari kamera atau galeri
3. **Simpan Data** - Simpan data ke database lokal (SharedPreferences)
4. **Dark Mode** - Tambah toggle untuk mode gelap
5. **Bahasa** - Multi bahasa (Indonesia & English)

## 🔧 Troubleshooting

### Masalah: Foto tidak muncul
**Solusi:**
1. Pastikan file ada di `assets/gambar/foto_profil.png`
2. Jalankan `flutter pub get`
3. Lakukan **Hot Restart** (bukan Hot Reload)
4. Stop dan jalankan ulang aplikasi

### Masalah: Error saat build
**Solusi:**
```bash
flutter clean
flutter pub get
flutter run
```

### Masalah: Teks terlalu panjang
**Solusi:** Gunakan text overflow
```dart
Text(
  value,
  style: const TextStyle(...),
  maxLines: 2,
  overflow: TextOverflow.ellipsis,
),
```

## 📱 Preview Hasil

Setelah edit, aplikasi akan menampilkan:
- ✅ Header gradient biru yang modern
- ✅ Foto profil Anda dengan shadow
- ✅ Data profil yang sudah Anda isi
- ✅ Menu saran dan kesan interaktif
- ✅ Tombol logout dengan konfirmasi

## 💡 Catatan Penting

1. **Hot Reload (r)** - Untuk perubahan kecil di UI
2. **Hot Restart (R)** - Untuk perubahan data/assets
3. **Full Rebuild** - Jika ada error persistent

## 🎓 Untuk Tugas Akhir

Pastikan Anda sudah:
- ✅ Ganti semua data dengan data Anda
- ✅ Tambahkan foto profil
- ✅ Test semua fitur (tombol, dialog, dll)
- ✅ Screenshot hasil aplikasi
- ✅ Isi form saran dan kesan

---

**Selamat mengerjakan! 🎉**

Jika ada pertanyaan, jangan ragu untuk bertanya.
