# 🏠 Halaman Beranda HexoCar

## ✨ Fitur Halaman Beranda

### 1. **Header dengan Logo Profil** 🎨
- Logo HexoCar dengan gradient biru modern
- Foto profil di pojok kanan atas
- Klik foto profil untuk ke halaman profil

### 2. **Search Bar** 🔍
- Cari mobil berdasarkan nama
- Auto-filter saat mengetik
- Tombol clear untuk menghapus pencarian

### 3. **Filter Section** 🎯

#### Filter Bahan Bakar:
- Semua (default)
- Bensin
- Diesel
- Hybrid
- Elektrik

#### Filter Transmisi:
- Semua (default)
- Manual
- Automatic
- CVT

### 4. **Tombol Aksi** ⚡
- **Tampilkan/Sembunyikan Filter** - Toggle filter section
- **Reset** - Kembalikan semua filter ke default

### 5. **Daftar Mobil** 🚗
- Kartu mobil dengan gambar
- Informasi lengkap (nama, harga, tahun, bahan bakar, transmisi)
- Tombol "Lihat Detail" untuk info lengkap
- Badge tahun di pojok gambar

### 6. **Detail Mobil (Bottom Sheet)** 📋
- Gambar besar mobil
- Spesifikasi lengkap
- Tombol "Hubungi Penjual"

## 📱 Cara Menggunakan

### Mencari Mobil
1. Ketik nama mobil di search bar
2. Hasil otomatis terfilter

### Menggunakan Filter
1. Tap tombol "Tampilkan Filter"
2. Pilih bahan bakar yang diinginkan
3. Pilih transmisi yang diinginkan
4. Hasil otomatis terfilter

### Melihat Detail Mobil
1. Tap tombol "Lihat Detail" pada kartu mobil
2. Bottom sheet akan muncul dengan info lengkap
3. Tap "Hubungi Penjual" untuk kontak

### Reset Filter
- Tap tombol "Reset" untuk mengembalikan ke default

## 🎨 Data Mobil

Aplikasi sudah memiliki 6 data mobil contoh:

1. **Toyota Avanza** - Bensin, Manual
2. **Honda CR-V** - Bensin, CVT
3. **Mitsubishi Xpander** - Bensin, Automatic
4. **Toyota Fortuner** - Diesel, Automatic
5. **Suzuki Ertiga** - Bensin, Manual
6. **Tesla Model 3** - Elektrik, Automatic

## 📸 Gambar Mobil (Opsional)

Anda bisa menambahkan gambar mobil di folder `assets/gambar/`:
- mobil1.jpg
- mobil2.jpg
- mobil3.jpg
- mobil4.jpg
- mobil5.jpg
- mobil6.jpg

Jika tidak ada gambar, akan ditampilkan icon mobil sebagai placeholder.

## 🔄 Navigasi

- **Home → Profil**: Tap foto profil di header
- **Profil → Home**: Gunakan back button

## 🎯 Fitur yang Bisa Dikembangkan

1. **Database** - Hubungkan dengan database real
2. **Favorit** - Simpan mobil favorit
3. **Sort** - Urutkan berdasarkan harga, tahun
4. **Filter Lanjutan** - Range harga, warna, lokasi
5. **Detail Gambar** - Galeri gambar mobil
6. **Perbandingan** - Bandingkan beberapa mobil
7. **Chat** - Chat langsung dengan penjual

## 🚀 Teknologi

- **State Management**: StatefulWidget
- **Filtering**: Real-time filtering dengan kondisi multiple
- **UI Components**: 
  - FilterChip untuk filter
  - TextField untuk pencarian
  - Card untuk list mobil
  - ModalBottomSheet untuk detail

---

**Selamat mencoba! 🎉**
