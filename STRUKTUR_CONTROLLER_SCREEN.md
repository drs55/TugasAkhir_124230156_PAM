# 📋 Struktur Controller & Screen - HexoCar App

## 🎯 Penjelasan Tanda dalam File

Setiap file halaman sudah dikasih **tanda/comment** untuk membedakan bagian **Controller (Logic)** dan **Screen (UI)**:

### 🎮 CONTROLLER/LOGIC
Bagian yang berisi **business logic**, **state management**, dan **data processing**:
- State variables (variabel untuk menyimpan data)
- Form controllers (TextEditingController, dll)
- Methods yang melakukan proses (Future, void)
- Validasi dan logic bisnis
- API calls / Database operations

### 🖥️ SCREEN/UI
Bagian yang berisi **tampilan visual** dan **widget tree**:
- Widget build() method
- UI Components (_build... methods)
- Layout dan styling
- Dekorasi visual

---

## 📂 File yang Sudah Ditandai

### 1️⃣ **halaman_login.dart**

```dart
// ============================================================================
// 🖥️ SCREEN/UI - Halaman Login
// ============================================================================
class HalamanLogin extends StatefulWidget { }

// ============================================================================
// 🎮 CONTROLLER/LOGIC - State management untuk Login
// ============================================================================
class _HalamanLoginState extends State<HalamanLogin> {
  // --- Form Controllers ---
  final _usernameController = TextEditingController();
  
  // --- State Variables ---
  bool _sedangMemuat = false;
  
  // --- CONTROLLER METHOD: Proses Login ---
  Future<void> _login() async { }
  
  // ============================================================================
  // 🖥️ SCREEN/UI - Widget Build Method (Tampilan)
  // ============================================================================
  @override
  Widget build(BuildContext context) { }
}
```

**Controller Methods:**
- `_login()` - Validasi & proses login dengan ServiceAuth

---

### 2️⃣ **halaman_register.dart**

```dart
// ============================================================================
// 🖥️ SCREEN/UI - Halaman Register
// ============================================================================
class HalamanRegister extends StatefulWidget { }

// ============================================================================
// 🎮 CONTROLLER/LOGIC - State management untuk Register
// ============================================================================
class _HalamanRegisterState extends State<HalamanRegister> {
  // --- Form Controllers ---
  final _namaController = TextEditingController();
  
  // --- State Variables ---
  bool _sedangMemuat = false;
  
  // --- CONTROLLER METHOD: Proses Register ---
  Future<void> _register() async { }
  
  // ============================================================================
  // 🖥️ SCREEN/UI - Widget Build Method (Tampilan)
  // ============================================================================
  @override
  Widget build(BuildContext context) { }
}
```

**Controller Methods:**
- `_register()` - Validasi & create new user

---

### 3️⃣ **halaman_beranda.dart**

```dart
// ============================================================================
// 🖥️ SCREEN/UI - Halaman Beranda (Home)
// ============================================================================
class HalamanBeranda extends StatefulWidget { }

// ============================================================================
// 🎮 CONTROLLER/LOGIC - State management untuk Beranda
// ============================================================================
class _HalamanBerandaState extends State<HalamanBeranda> {
  // --- Form Controllers ---
  final TextEditingController _pencarianController = TextEditingController();
  
  // --- State Variables ---
  String _bahanBakarTerpilih = 'Semua';
  String _transmisiTerpilih = 'Semua';
  List<ModelMobil> _daftarMobil = [];
  
  // --- CONTROLLER METHOD: Load Current User ---
  Future<void> _loadUser() async { }
  
  // --- CONTROLLER METHOD: Load Mobil dari Database & API ---
  Future<void> _loadData() async { }
  
  // --- CONTROLLER METHOD: Reset Filter ---
  void _resetFilter() { }
  
  // ============================================================================
  // 🖥️ SCREEN/UI - Widget Build Method (Tampilan)
  // ============================================================================
  @override
  Widget build(BuildContext context) { }
}
```

**Controller Methods:**
- `_loadUser()` - Get current user dari ServiceAuth
- `_loadData()` - Load mobil dari database lokal + API JDM
- `_resetFilter()` - Reset filter pencarian

---

### 4️⃣ **halaman_tambah_mobil.dart**

```dart
// ============================================================================
// 🖥️ SCREEN/UI - StatefulWidget untuk tampilan halaman tambah mobil
// ============================================================================
class HalamanTambahMobil extends StatefulWidget {
  // ...
}

// ============================================================================
// 🎮 CONTROLLER/LOGIC - State management dan business logic
// ============================================================================
class _HalamanTambahMobilState extends State<HalamanTambahMobil> {
  // --- Form Controllers ---
  final _namaController = TextEditingController();
  
  // --- State Variables ---
  String _bahanBakarTerpilih = 'Bensin';
  
  // --- CONTROLLER METHOD: Refinement Akurasi GPS ---
  Future<void> _refineAkurasiLokasi() async { }
  
  // --- CONTROLLER METHOD: Format Harga ---
  String _formatHarga(String value) { }
  
  // --- CONTROLLER METHOD: Pilih Gambar ---
  Future<void> _pilihGambar() async { }
  
  // --- CONTROLLER METHOD: Ambil Lokasi GPS ---
  Future<void> _ambilLokasiSaatIni() async { }
  
  // --- CONTROLLER METHOD: Hapus Lokasi ---
  void _hapusLokasi() { }
  
  // --- CONTROLLER METHOD: Simpan Mobil ---
  Future<void> _simpanMobil() async { }
  
  // ============================================================================
  // 🖥️ SCREEN/UI - Widget Build Method (Tampilan)
  // ============================================================================
  @override
  Widget build(BuildContext context) {
    // UI Code disini
  }
}
```

**Controller Methods:**
- `_refineAkurasiLokasi()` - Tingkatkan akurasi GPS
- `_formatHarga()` - Format angka dengan separator
- `_pilihGambar()` - Image picker logic
- `_ambilLokasiSaatIni()` - Ambil koordinat GPS
- `_hapusLokasi()` - Reset location data
- `_simpanMobil()` - Validasi & simpan ke database

---

### 5️⃣ **halaman_beli_mobil.dart**

```dart
// ============================================================================
// 🖥️ SCREEN/UI - Halaman Detail & Beli Mobil
// ============================================================================
class HalamanBeliMobil extends StatefulWidget { }

// ============================================================================
// 🎮 CONTROLLER/LOGIC - State management untuk Beli Mobil
// ============================================================================
class _HalamanBeliMobilState extends State<HalamanBeliMobil> {
  // --- Form Controllers ---
  final _namaController = TextEditingController();
  final _teleponController = TextEditingController();
  
  // --- State Variables ---
  String _mataUangTerpilih = 'IDR';
  Map<String, double>? _rates;
  Timer? _timer;
  
  // --- CONTROLLER METHOD: Load Exchange Rates ---
  Future<void> _loadRates() async { }
  
  // --- CONTROLLER METHOD: Proses Pembelian dengan Validasi Form ---
  void _prosesPembelian() { }
  
  // --- CONTROLLER METHOD: Buka Google Maps dengan Koordinat ---
  Future<void> _bukaGoogleMaps() async { }
  
  // ============================================================================
  // 🖥️ SCREEN/UI - Widget Build Method (Tampilan)
  // ============================================================================
  @override
  Widget build(BuildContext context) { }
}
```

**Controller Methods:**
- `_loadRates()` - Fetch live currency exchange rates dari API
- `_prosesPembelian()` - Validasi form, simpan transaksi, kirim notifikasi
- `_bukaGoogleMaps()` - Launch Google Maps dengan koordinat lokasi mobil

---

### 6️⃣ **halaman_profil.dart**

```dart
// ============================================================================
// 🖥️ SCREEN/UI - Halaman Login
// ============================================================================
class HalamanLogin extends StatefulWidget { }

// ============================================================================
// 🎮 CONTROLLER/LOGIC - State management untuk Login
// ============================================================================
class _HalamanLoginState extends State<HalamanLogin> {
  // --- Form Controllers ---
  final _usernameController = TextEditingController();
  
  // --- State Variables ---
  bool _sedangMemuat = false;
  
  // --- CONTROLLER METHOD: Proses Login ---
  Future<void> _login() async { }
  
  // ============================================================================
  // 🖥️ SCREEN/UI - Widget Build Method (Tampilan)
  // ============================================================================
  @override
  Widget build(BuildContext context) { }
}
```

**Controller Methods:**
- `_login()` - Validasi & proses login dengan ServiceAuth

---

### 3️⃣ **halaman_register.dart**

```dart
// ============================================================================
// 🖥️ SCREEN/UI - Halaman Register
// ============================================================================
class HalamanRegister extends StatefulWidget { }

// ============================================================================
// 🎮 CONTROLLER/LOGIC - State management untuk Register
// ============================================================================
class _HalamanRegisterState extends State<HalamanRegister> {
  // --- Form Controllers ---
  final _namaController = TextEditingController();
  
  // --- State Variables ---
  bool _sedangMemuat = false;
  
  // --- CONTROLLER METHOD: Proses Register ---
  Future<void> _register() async { }
  
  // ============================================================================
  // 🖥️ SCREEN/UI - Widget Build Method (Tampilan)
  // ============================================================================
  @override
  Widget build(BuildContext context) { }
}
```

**Controller Methods:**
- `_register()` - Validasi & create new user

---

### 4️⃣ **halaman_profil.dart**

```dart
// ============================================================================
// 🖥️ SCREEN/UI - Halaman Profil User
// ============================================================================
class HalamanProfil extends StatefulWidget { }

// ============================================================================
// 🎮 CONTROLLER/LOGIC - State management untuk Profil
// ============================================================================
class _HalamanProfilState extends State<HalamanProfil> {
  // --- State Variables ---
  List<ModelMobil> _daftarMobilSaya = [];
  ModelUser? _currentUser;
  
  // --- CONTROLLER METHOD: Load User Data ---
  Future<void> _muatDataUser() async { }
  
  // --- CONTROLLER METHOD: Load List Mobil User ---
  Future<void> _muatMobilSaya() async { }
  
  // --- CONTROLLER METHOD: Hapus Mobil dengan Konfirmasi ---
  Future<void> _hapusMobil(ModelMobil mobil) async { }
  
  // --- CONTROLLER METHOD: Pilih Foto Profil ---
  Future<void> _pilihFotoProfil() async { }
  
  // --- CONTROLLER METHOD: Dialog Konfirmasi Logout ---
  void _tampilkanDialogKonfirmasiKeluar(BuildContext context) { }
  
  // --- CONTROLLER METHOD: Bottom Sheet Developer Info ---
  void _tampilkanInfoDeveloper(BuildContext context) { }
  
  // --- CONTROLLER METHOD: Dialog Saran & Kesan ---
  void _tampilkanDialogSaranKesan(BuildContext context) { }
  
  // ============================================================================
  // 🖥️ SCREEN/UI - Widget Build Method (Tampilan)
  // ============================================================================
  @override
  Widget build(BuildContext context) { }
  
  // --- UI COMPONENT: Kartu Informasi User ---
  Widget _buildKartuInformasi(BuildContext context) { }
  
  // --- UI COMPONENT: List Mobil yang Diposting User ---
  Widget _buildMobilSaya() { }
  
  // --- UI COMPONENT: Menu Saran & Kesan ---
  Widget _buildMenuSaranKesan(BuildContext context) { }
  
  // Dan component UI lainnya...
}
```

**Controller Methods:**
- `_muatDataUser()` - Fetch current user dari Hive
- `_muatMobilSaya()` - Fetch mobil user dari database
- `_hapusMobil()` - Delete mobil dengan confirmation dialog
- `_pilihFotoProfil()` - Image picker & update profil
- `_tampilkanDialogKonfirmasiKeluar()` - Logout confirmation
- `_tampilkanInfoDeveloper()` - Show developer bottom sheet
- `_tampilkanDialogSaranKesan()` - Show feedback dialog

**UI Components:**
- `_buildKartuInformasi()` - Card informasi user
- `_buildMobilSaya()` - List mobil yang diposting
- `_buildMenuSaranKesan()` - Menu saran & kesan
- `_buildMenuRiwayatTransaksi()` - Menu riwayat
- `_buildTombolDeveloper()` - Button developer info
- `_buildTombolKeluar()` - Logout button

---

## 🔑 Panduan Cepat

### Identifikasi CONTROLLER:
✅ Method dengan `Future<void>`  
✅ Method yang mengubah state dengan `setState()`  
✅ Method yang call API/Database  
✅ Validasi form dan logic  
✅ TextEditingController, bool, String variables  

### Identifikasi SCREEN/UI:
✅ Method `Widget build(BuildContext context)`  
✅ Method `Widget _buildNamaComponent()`  
✅ Return widget tree (Scaffold, Container, Column, dll)  
✅ Styling dan decoration  
✅ Layout visual  

---

## 📝 Catatan

1. **1 File = Controller + Screen** (tidak dipisah ke 2 file berbeda)
2. **Comment tanda** memudahkan identifikasi bagian logic vs UI
3. **Struktur bersih** tetap dalam 1 file tapi terorganisir
4. **Mudah maintenance** karena sudah jelas mana logic mana view

---

Dibuat dengan 💙 oleh **HexoCar Development Team**
