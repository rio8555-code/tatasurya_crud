import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'models/planet.dart';
import 'services/database_service.dart';
import 'screens/home_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  
  // Inisialisasi Hive
  await Hive.initFlutter();
  
  // Registrasi adapter
  Hive.registerAdapter(PlanetAdapter());
  
  // Buka box
  await Hive.openBox<Planet>('planets');
  
  // Tambahkan data awal jika kosong
  final db = DatabaseService();
  await db.tambahDataAwal();
  
  runApp(const TataSuryaApp());
}

class TataSuryaApp extends StatelessWidget {
  const TataSuryaApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Tata Surya',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.dark(
          primary: Colors.orange,
          secondary: Colors.indigo[400]!,
          surface: Colors.indigo[900]!,
        ),
        appBarTheme: AppBarTheme(
          backgroundColor: Colors.indigo[900],
          foregroundColor: Colors.white,
        ),
        floatingActionButtonTheme: const FloatingActionButtonThemeData(
          backgroundColor: Colors.orange,
          foregroundColor: Colors.white,
        ),
      ),
      home: const HomeScreen(),
    );
  }
}
