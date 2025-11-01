# Cara Pakai Controller Pattern

## Struktur File

```
lib/
├── controller/
│   └── tambah_mobil_controller.dart  ← LOGIC & STATE
├── halaman/
│   └── halaman_tambah_mobil.dart     ← UI ONLY
└── model/
    └── ...
```

## Controller (Logic)

File: `lib/controller/tambah_mobil_controller.dart`

**Isi:**
- ✅ Form Controllers (nama, harga, tahun, deskripsi)
- ✅ State variables (dropdown, image, location, loading)
- ✅ Business Logic (pilihGambar, ambilLokasi, simpanMobil)
- ✅ Validasi
- ✅ API calls ke Service

**Tidak Ada:**
- ❌ Widget
- ❌ BuildContext (kecuali di parameter method)
- ❌ UI code

## Screen (UI)

File: `lib/halaman/halaman_tambah_mobil.dart`

**Isi:**
- ✅ Widget build methods
- ✅ Layout & Design
- ✅ Event handlers (onTap, onChanged) → panggil controller
- ✅ Listener ke controller untuk update UI

**Tidak Ada:**
- ❌ Business logic
- ❌ Direct API calls
- ❌ Complex data manipulation

## Contoh Penggunaan

### 1. Di Screen, Inisialisasi Controller

```dart
class _HalamanTambahMobilState extends State<HalamanTambahMobil> {
  late TambahMobilController controller;
  
  @override
  void initState() {
    super.initState();
    controller = TambahMobilController();
    controller.addListener(() => setState(() {})); // Auto rebuild on change
  }
  
  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }
}
```

### 2. Gunakan Controller di Widget

```dart
// Nama TextField
TextField(
  controller: controller.namaController,  // ← dari controller
  decoration: InputDecoration(hintText: 'Nama Mobil'),
)

// Dropdown Bahan Bakar
DropdownButton<String>(
  value: controller.bahanBakarTerpilih,  // ← dari controller
  items: controller.pilihanBahanBakar.map((item) {
    return DropdownMenuItem(value: item, child: Text(item));
  }).toList(),
  onChanged: (value) {
    if (value != null) {
      controller.setBahanBakar(value);  // ← panggil controller method
    }
  },
)

// Button Pilih Gambar
ElevatedButton(
  onPressed: () => controller.pilihGambar(context),  // ← controller method
  child: Text('Pilih Gambar'),
)

// Preview Gambar
if (controller.bytesGambar != null)  // ← data dari controller
  Image.memory(controller.bytesGambar!)
else
  Icon(Icons.image)

// Button Ambil Lokasi
ElevatedButton(
  onPressed: controller.sedangMengambilLokasi  // ← check state
      ? null 
      : () => controller.ambilLokasiSaatIni(context),  // ← controller method
  child: controller.sedangMengambilLokasi  // ← show loading
      ? CircularProgressIndicator()
      : Text('Ambil Lokasi'),
)

// Button Simpan
ElevatedButton(
  onPressed: () => controller.simpanMobil(context),  // ← controller method
  child: Text('Simpan'),
)
```

## Keuntungan Pattern Ini

### ✅ Separation of Concerns
- **Controller** = Business Logic
- **Screen** = UI/Tampilan
- Mudah dicari bug (logic di controller, UI di screen)

### ✅ Reusable
- Controller bisa dipakai di screen lain
- Logic tidak terikat ke widget tertentu

### ✅ Testable
- Controller bisa di-test tanpa UI
- Mock testing lebih mudah

### ✅ Maintainable
- Update logic → edit controller
- Update UI → edit screen
- Tidak campur-campur

## Perbandingan

### SEBELUM (Campur Logic + UI)
```dart
class _HalamanTambahMobilState extends State<HalamanTambahMobil> {
  final _namaController = TextEditingController();
  XFile? _gambar;
  
  Future<void> _pilihGambar() async {
    // Logic di sini campur dengan State
    final image = await ImagePicker().pickImage(...);
    setState(() => _gambar = image);
  }
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          TextField(controller: _namaController),
          ElevatedButton(
            onPressed: _pilihGambar,  // Logic method di State
            child: Text('Pilih'),
          ),
        ],
      ),
    );
  }
}
```

### SESUDAH (Terpisah Logic + UI)
```dart
// ===== CONTROLLER (Logic) =====
class TambahMobilController extends ChangeNotifier {
  final namaController = TextEditingController();
  XFile? gambar;
  
  Future<void> pilihGambar(BuildContext context) async {
    final image = await ImagePicker().pickImage(...);
    gambar = image;
    notifyListeners();  // Notify UI to rebuild
  }
}

// ===== SCREEN (UI) =====
class _HalamanTambahMobilState extends State<HalamanTambahMobil> {
  late TambahMobilController controller;
  
  @override
  void initState() {
    super.initState();
    controller = TambahMobilController();
    controller.addListener(() => setState(() {}));
  }
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          TextField(controller: controller.namaController),
          ElevatedButton(
            onPressed: () => controller.pilihGambar(context),
            child: Text('Pilih'),
          ),
        ],
      ),
    );
  }
}
```

## Method di Controller

| Method | Kegunaan |
|--------|----------|
| `setBahanBakar(value)` | Update dropdown bahan bakar |
| `setTransmisi(value)` | Update dropdown transmisi |
| `formatHarga(value)` | Format angka dengan titik pemisah |
| `pilihGambar(context)` | Buka galeri, pilih gambar |
| `ambilLokasiSaatIni(context)` | Ambil GPS location |
| `refineAkurasiLokasi(context)` | Perbaiki akurasi lokasi (10 sample) |
| `hapusLokasi(context)` | Hapus data lokasi |
| `simpanMobil(context)` | Validasi + Simpan ke database |

## Tips

1. **Jangan** taruh `BuildContext` sebagai field di controller
2. **Gunakan** `notifyListeners()` setelah update state
3. **Dispose** controller di `dispose()` widget
4. **Add listener** di `initState()` untuk auto rebuild
5. **Passing context** sebagai parameter method saat butuh

## File Yang Sudah Dibuat

✅ `lib/controller/tambah_mobil_controller.dart` - **Sudah jadi!**

File `halaman_tambah_mobil.dart` terlalu besar (1019 baris) untuk di-replace otomatis.

**Cara Manual:**
1. Buka `halaman_tambah_mobil.dart`
2. Hapus semua logic (state variable, method `_pilihGambar`, `_ambilLokasi`, dll)
3. Tambah controller di `initState`:
   ```dart
   late TambahMobilController controller;
   
   @override
   void initState() {
     super.initState();
     controller = TambahMobilController();
     controller.addListener(() => setState(() {}));
   }
   ```
4. Replace semua `_namaController` → `controller.namaController`
5. Replace semua `_pilihGambar()` → `controller.pilihGambar(context)`
6. Dan seterusnya...

Atau bisa saya buatkan file baru yang sudah clean?
