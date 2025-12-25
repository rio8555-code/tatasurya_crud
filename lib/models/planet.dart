import 'package:hive/hive.dart';

part 'planet.g.dart';

@HiveType(typeId: 0)
class Planet extends HiveObject {
  @HiveField(0)
  String nama;

  @HiveField(1)
  String deskripsi;

  @HiveField(2)
  double jarakDariMatahari; // dalam juta km

  @HiveField(3)
  double diameter; // dalam km

  @HiveField(4)
  int jumlahBulan;

  @HiveField(5)
  String gambarUrl;

  Planet({
    required this.nama,
    required this.deskripsi,
    required this.jarakDariMatahari,
    required this.diameter,
    required this.jumlahBulan,
    this.gambarUrl = '',
  });
}
