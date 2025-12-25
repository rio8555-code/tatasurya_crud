# 🌌 Tata Surya App

Aplikasi CRUD sederhana untuk mempelajari tata surya menggunakan Flutter dan Hive Database.

## 📱 Fitur

- ✅ **Create** - Tambah planet baru dengan informasi lengkap
- ✅ **Read** - Lihat daftar semua planet dan detail masing-masing
- ✅ **Update** - Edit informasi planet yang sudah ada
- ✅ **Delete** - Hapus planet dengan konfirmasi (swipe atau tombol delete)

## 🛠️ Teknologi

- **Flutter** - Framework UI
- **Hive** - NoSQL database lokal yang ringan dan cepat
- **Material Design 3** - Modern UI components

## 📁 Struktur Folder

```
lib/
├── main.dart                    # Entry point aplikasi
├── models/
│   ├── planet.dart              # Model Planet dengan Hive annotations
│   └── planet.g.dart            # Generated TypeAdapter
├── services/
│   └── database_service.dart    # CRUD operations
└── screens/
    ├── home_screen.dart         # Halaman utama (list planet)
    ├── planet_form_screen.dart  # Form tambah/edit planet
    └── planet_detail_screen.dart # Detail planet
```

## 🚀 Cara Menjalankan

### 1. Clone atau download project

### 2. Install dependencies
```bash
flutter pub get
```

### 3. Generate Hive TypeAdapter (opsional - sudah disediakan)
```bash
flutter packages pub run build_runner build
```

### 4. Jalankan aplikasi
```bash
flutter run
```

## 📝 Model Planet

```dart
class Planet {
  String nama;           // Nama planet
  String deskripsi;      // Deskripsi singkat
  double jarakDariMatahari; // Jarak dalam juta km
  double diameter;       // Diameter dalam km
  int jumlahBulan;       // Jumlah satelit alami
  String gambarUrl;      // Emoji planet
}
```

## 🎨 Screenshots

### Home Screen
- Menampilkan daftar planet dengan card yang menarik
- Swipe ke kiri untuk menghapus
- Tap card untuk melihat detail
- FAB untuk menambah planet baru

### Form Screen
- Pilih emoji planet
- Input nama, deskripsi, jarak, diameter, dan jumlah bulan
- Validasi input

### Detail Screen
- Tampilan detail dengan animasi SliverAppBar
- Info cards untuk data numerik
- Fun facts berdasarkan karakteristik planet
- Tombol edit dan hapus

## 💡 Catatan Pengembangan

### Hive TypeAdapter
File `planet.g.dart` adalah TypeAdapter yang di-generate oleh `hive_generator`. 
Jika Anda mengubah model `Planet`, jalankan:
```bash
flutter packages pub run build_runner build --delete-conflicting-outputs
```

### Data Awal
Aplikasi akan otomatis menambahkan 8 planet tata surya saat pertama kali dijalankan.

## 📄 Lisensi

MIT License - Bebas digunakan untuk pembelajaran
