# 🚗 API Daftar Mobil - Dokumentasi

## 📋 Overview

Service ini menyediakan 3 cara untuk mendapatkan data mobil:
1. **RapidAPI Car Data** - Real car data dari RapidAPI (butuh API key)
2. **Free Car API** - Free alternative API (no auth)
3. **Mock API** - Dummy data untuk testing (recommended untuk demo)

---

## 🚀 Quick Start

### 1. Gunakan Mock API (Tanpa Setup)

Cara termudah untuk testing:

```dart
import 'package:bismmilah_ta/model/service_mobil_api.dart';

// Di dalam State widget
List<ModelMobil> _daftarMobil = [];

Future<void> loadMobil() async {
  final mobils = await ServiceMobilAPI.fetchMockData();
  setState(() {
    _daftarMobil = mobils;
  });
}
```

### 2. Gunakan Auto Fallback (Coba semua API)

Otomatis try RapidAPI → Free API → Mock Data:

```dart
final mobils = await ServiceMobilAPI.fetchDenganFallback();
```

---

## 🔑 Setup RapidAPI (Optional)

Jika ingin menggunakan real car data:

### Step 1: Daftar RapidAPI
1. Buka https://rapidapi.com/
2. Sign up (gratis)
3. Search "Car Data API"
4. Subscribe (pilih free plan)
5. Copy API Key

### Step 2: Update API Key

Edit file `lib/model/service_mobil_api.dart`:

```dart
static const String _rapidApiKey = 'PASTE_API_KEY_DISINI';
```

### Step 3: Test API

```dart
final mobils = await ServiceMobilAPI.fetchDariRapidAPI();
```

---

## 📖 Method Available

### 1. `fetchMockData()` - Mock API (Recommended)
**Deskripsi:** Dummy data untuk testing tanpa internet
**Return:** `Future<List<ModelMobil>>`
**Data:** 5 mobil Indonesia (Honda, Toyota, Mazda, Hyundai, Nissan)

```dart
final mobils = await ServiceMobilAPI.fetchMockData();
// Data langsung tersedia, no internet needed
```

### 2. `fetchDariRapidAPI()` - Real Car Data
**Deskripsi:** Fetch dari RapidAPI Car Data
**Requires:** API Key
**Return:** `Future<List<ModelMobil>>`

```dart
final mobils = await ServiceMobilAPI.fetchDariRapidAPI();
```

### 3. `fetchDariFreeCarAPI()` - Free Alternative
**Deskripsi:** Fetch dari Free Car API (myfakeapi.com)
**Requires:** No auth
**Return:** `Future<List<ModelMobil>>`

```dart
final mobils = await ServiceMobilAPI.fetchDariFreeCarAPI();
```

### 4. `fetchByMerk(String merk)` - Filter by Brand
**Deskripsi:** Fetch mobil berdasarkan merk (RapidAPI only)
**Parameter:** `merk` - Toyota, Honda, etc.
**Return:** `Future<List<ModelMobil>>`

```dart
final toyotas = await ServiceMobilAPI.fetchByMerk('Toyota');
```

### 5. `fetchByTahun(String tahun)` - Filter by Year
**Deskripsi:** Fetch mobil berdasarkan tahun (RapidAPI only)
**Parameter:** `tahun` - 2024, 2023, etc.
**Return:** `Future<List<ModelMobil>>`

```dart
final mobil2024 = await ServiceMobilAPI.fetchByTahun('2024');
```

### 6. `fetchDenganFallback()` - Auto Fallback
**Deskripsi:** Coba RapidAPI → Free API → Mock Data secara otomatis
**Return:** `Future<List<ModelMobil>>`
**Recommended:** ✅ Untuk production

```dart
final mobils = await ServiceMobilAPI.fetchDenganFallback();
// Selalu return data, tidak pernah kosong
```

---

## 🎯 Contoh Penggunaan Lengkap

### Halaman List Mobil dengan Loading & Error

```dart
import 'package:flutter/material.dart';
import 'package:bismmilah_ta/model/service_mobil_api.dart';
import 'package:bismmilah_ta/model/model_mobil.dart';

class HalamanMobilAPI extends StatefulWidget {
  const HalamanMobilAPI({super.key});

  @override
  State<HalamanMobilAPI> createState() => _HalamanMobilAPIState();
}

class _HalamanMobilAPIState extends State<HalamanMobilAPI> {
  List<ModelMobil> _mobils = [];
  bool _loading = true;
  String _error = '';

  @override
  void initState() {
    super.initState();
    _loadData();
  }

  Future<void> _loadData() async {
    setState(() {
      _loading = true;
      _error = '';
    });

    try {
      // Gunakan mock data (paling aman)
      final mobils = await ServiceMobilAPI.fetchMockData();
      
      setState(() {
        _mobils = mobils;
        _loading = false;
      });
    } catch (e) {
      setState(() {
        _error = e.toString();
        _loading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    if (_loading) {
      return const Center(child: CircularProgressIndicator());
    }

    if (_error.isNotEmpty) {
      return Center(child: Text('Error: $_error'));
    }

    return ListView.builder(
      itemCount: _mobils.length,
      itemBuilder: (context, index) {
        final mobil = _mobils[index];
        return ListTile(
          title: Text(mobil.nama),
          subtitle: Text(mobil.harga),
        );
      },
    );
  }
}
```

---

## 🧪 Testing

### Test Mock API
```dart
// Harus return 5 mobil
final mobils = await ServiceMobilAPI.fetchMockData();
print('Jumlah mobil: ${mobils.length}'); // Output: 5
```

### Test dengan Delay
```dart
// Mock API punya delay 1 detik untuk simulate network
final start = DateTime.now();
await ServiceMobilAPI.fetchMockData();
final end = DateTime.now();
print('Delay: ${end.difference(start).inSeconds}s'); // ~1 second
```

---

## 📊 Data Structure

### Mock Data Response
```dart
[
  {
    "id": "api_1",
    "nama": "Honda CR-V Turbo Prestige",
    "harga": "Rp 750000000",
    "tahun": "2024",
    "bahanBakar": "Bensin",
    "transmisi": "CVT",
    "latitude": -6.2088,
    "longitude": 106.8456,
    "alamat": "Jakarta, Indonesia"
  },
  // ... 4 mobil lainnya
]
```

---

## 🎨 Cara Pakai di Halaman Beranda

### Option 1: Tambah Tombol "Lihat Mobil API"

Edit `halaman_beranda.dart`:

```dart
// Tambahkan di AppBar atau Body
ElevatedButton.icon(
  onPressed: () {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => const HalamanDaftarMobilAPI(),
      ),
    );
  },
  icon: const Icon(Icons.cloud),
  label: const Text('Lihat Mobil dari API'),
)
```

### Option 2: Ganti List Mobil Lokal dengan API

Edit `halaman_beranda.dart`:

```dart
@override
void initState() {
  super.initState();
  _muatDataMobil();
}

Future<void> _muatDataMobil() async {
  setState(() => _sedangMemuat = true);
  
  // Ganti ServiceMobil dengan ServiceMobilAPI
  final mobils = await ServiceMobilAPI.fetchMockData();
  
  setState(() {
    _daftarMobil = mobils;
    _daftarMobilTerfilter = mobils;
    _sedangMemuat = false;
  });
}
```

---

## 🔧 Troubleshooting

### Error: "XMLHttpRequest error"
**Solusi:** Gunakan Mock API dulu, atau setup CORS jika pakai web

### Error: "Failed host lookup"
**Solusi:** Cek internet connection, atau gunakan Mock API

### Error: "API key invalid"
**Solusi:** Pastikan API key sudah benar di `service_mobil_api.dart`

---

## 📝 Notes

- Mock API selalu tersedia tanpa internet ✅
- Mock API punya delay 1 detik untuk simulate real API ⏱️
- Data Mock sudah include lokasi (latitude/longitude) 📍
- Semua API auto-convert ke format `ModelMobil` 🔄
- Harga otomatis di-format ke Rupiah 💰

---

## 🎯 Recommendation

**Untuk Tugas Akhir/Demo:**
- ✅ Gunakan `fetchMockData()` 
- ✅ Atau `fetchDenganFallback()` (lebih impressive)

**Untuk Production:**
- ✅ Gunakan `fetchDenganFallback()` (always return data)
- ✅ Setup RapidAPI untuk real car data

---

## 📞 Support

Jika ada error atau pertanyaan:
1. Check console log untuk error message
2. Pastikan package `http` sudah ter-install
3. Test dengan Mock API dulu sebelum pakai real API

---

**Happy Coding! 🚀**
