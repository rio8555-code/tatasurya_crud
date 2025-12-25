import 'package:hive/hive.dart';
import '../models/planet.dart';

class DatabaseService {
  static const String boxName = 'planets';
  
  // Mendapatkan box planets
  Box<Planet> get _box => Hive.box<Planet>(boxName);

  // CREATE - Menambah planet baru
  Future<void> tambahPlanet(Planet planet) async {
    await _box.add(planet);
  }

  // READ - Mendapatkan semua planet
  List<Planet> semuaPlanet() {
    return _box.values.toList();
  }

  // READ - Mendapatkan planet berdasarkan index
  Planet? getPlanet(int index) {
    return _box.getAt(index);
  }

  // UPDATE - Mengupdate planet
  Future<void> updatePlanet(int index, Planet planet) async {
    await _box.putAt(index, planet);
  }

  // DELETE - Menghapus planet
  Future<void> hapusPlanet(int index) async {
    await _box.deleteAt(index);
  }

  // Menambahkan data awal jika database kosong
  Future<void> tambahDataAwal() async {
    if (_box.isEmpty) {
      final dataPlanet = [
        Planet(
          nama: 'Merkurius',
          deskripsi: 'Planet terkecil dan terdekat dengan Matahari.',
          jarakDariMatahari: 57.9,
          diameter: 4879,
          jumlahBulan: 0,
          gambarUrl: '☿️',
        ),
        Planet(
          nama: 'Venus',
          deskripsi: 'Planet terpanas di tata surya dengan atmosfer tebal.',
          jarakDariMatahari: 108.2,
          diameter: 12104,
          jumlahBulan: 0,
          gambarUrl: '♀️',
        ),
        Planet(
          nama: 'Bumi',
          deskripsi: 'Satu-satunya planet yang diketahui memiliki kehidupan.',
          jarakDariMatahari: 149.6,
          diameter: 12756,
          jumlahBulan: 1,
          gambarUrl: '🌍',
        ),
        Planet(
          nama: 'Mars',
          deskripsi: 'Planet merah dengan gunung tertinggi di tata surya.',
          jarakDariMatahari: 227.9,
          diameter: 6792,
          jumlahBulan: 2,
          gambarUrl: '🔴',
        ),
        Planet(
          nama: 'Jupiter',
          deskripsi: 'Planet terbesar dengan Bintik Merah Besar yang ikonik.',
          jarakDariMatahari: 778.3,
          diameter: 142984,
          jumlahBulan: 95,
          gambarUrl: '🟤',
        ),
        Planet(
          nama: 'Saturnus',
          deskripsi: 'Planet dengan cincin spektakuler yang terkenal.',
          jarakDariMatahari: 1427,
          diameter: 120536,
          jumlahBulan: 146,
          gambarUrl: '🪐',
        ),
        Planet(
          nama: 'Uranus',
          deskripsi: 'Planet es raksasa yang berotasi miring.',
          jarakDariMatahari: 2871,
          diameter: 51118,
          jumlahBulan: 28,
          gambarUrl: '🔵',
        ),
        Planet(
          nama: 'Neptunus',
          deskripsi: 'Planet terjauh dengan angin terkencang di tata surya.',
          jarakDariMatahari: 4497,
          diameter: 49528,
          jumlahBulan: 16,
          gambarUrl: '🔵',
        ),
      ];

      for (var planet in dataPlanet) {
        await tambahPlanet(planet);
      }
    }
  }
}
