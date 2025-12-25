import 'package:flutter/material.dart';
import '../models/planet.dart';
import '../services/database_service.dart';
import 'planet_form_screen.dart';

class PlanetDetailScreen extends StatelessWidget {
  final Planet planet;
  final int index;

  const PlanetDetailScreen({
    super.key,
    required this.planet,
    required this.index,
  });

  @override
  Widget build(BuildContext context) {
    final DatabaseService db = DatabaseService();

    return Scaffold(
      backgroundColor: Colors.indigo[900],
      body: CustomScrollView(
        slivers: [
          // App Bar dengan animasi
          SliverAppBar(
            expandedHeight: 250,
            pinned: true,
            backgroundColor: Colors.indigo[900],
            foregroundColor: Colors.white,
            flexibleSpace: FlexibleSpaceBar(
              title: Text(
                planet.nama,
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  shadows: [
                    Shadow(
                      offset: Offset(0, 1),
                      blurRadius: 3.0,
                      color: Colors.black54,
                    ),
                  ],
                ),
              ),
              background: Container(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [
                      Colors.indigo[600]!,
                      Colors.indigo[900]!,
                    ],
                  ),
                ),
                child: Center(
                  child: Hero(
                    tag: 'planet-${planet.nama}',
                    child: Text(
                      planet.gambarUrl.isNotEmpty ? planet.gambarUrl : '🪐',
                      style: const TextStyle(fontSize: 120),
                    ),
                  ),
                ),
              ),
            ),
            actions: [
              // Tombol Edit
              IconButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => PlanetFormScreen(
                        planet: planet,
                        index: index,
                      ),
                    ),
                  ).then((_) {
                    // Refresh setelah edit
                    Navigator.pop(context);
                  });
                },
                icon: const Icon(Icons.edit),
              ),
              // Tombol Hapus
              IconButton(
                onPressed: () {
                  showDialog(
                    context: context,
                    builder: (context) => AlertDialog(
                      title: const Text('Hapus Planet'),
                      content: Text(
                        'Apakah Anda yakin ingin menghapus ${planet.nama}?',
                      ),
                      actions: [
                        TextButton(
                          onPressed: () => Navigator.pop(context),
                          child: const Text('Batal'),
                        ),
                        TextButton(
                          onPressed: () async {
                            await db.hapusPlanet(index);
                            if (context.mounted) {
                              Navigator.pop(context); // Close dialog
                              Navigator.pop(context); // Go back
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(
                                  content: Text('${planet.nama} telah dihapus'),
                                  backgroundColor: Colors.red[400],
                                ),
                              );
                            }
                          },
                          style: TextButton.styleFrom(
                            foregroundColor: Colors.red,
                          ),
                          child: const Text('Hapus'),
                        ),
                      ],
                    ),
                  );
                },
                icon: const Icon(Icons.delete),
              ),
            ],
          ),

          // Content
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Deskripsi
                  _buildSection(
                    title: 'Tentang',
                    child: Text(
                      planet.deskripsi,
                      style: TextStyle(
                        color: Colors.white.withOpacity(0.9),
                        fontSize: 16,
                        height: 1.5,
                      ),
                    ),
                  ),
                  const SizedBox(height: 24),

                  // Info Cards
                  const Text(
                    'Informasi',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 16),

                  // Grid of info cards
                  Row(
                    children: [
                      Expanded(
                        child: _buildInfoCard(
                          icon: Icons.straighten,
                          label: 'Jarak dari Matahari',
                          value: '${planet.jarakDariMatahari} juta km',
                          color: Colors.orange,
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: _buildInfoCard(
                          icon: Icons.circle_outlined,
                          label: 'Diameter',
                          value: '${planet.diameter.toStringAsFixed(0)} km',
                          color: Colors.blue,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      Expanded(
                        child: _buildInfoCard(
                          icon: Icons.nights_stay,
                          label: 'Jumlah Bulan',
                          value: '${planet.jumlahBulan}',
                          color: Colors.purple,
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: _buildInfoCard(
                          icon: Icons.speed,
                          label: 'Urutan',
                          value: 'Planet ke-${index + 1}',
                          color: Colors.green,
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 24),

                  // Fun Fact Section
                  _buildSection(
                    title: 'Fakta Menarik',
                    child: _buildFunFact(planet),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSection({
    required String title,
    required Widget child,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 12),
        Container(
          width: double.infinity,
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: Colors.white.withOpacity(0.1),
            borderRadius: BorderRadius.circular(16),
            border: Border.all(
              color: Colors.white.withOpacity(0.1),
            ),
          ),
          child: child,
        ),
      ],
    );
  }

  Widget _buildInfoCard({
    required IconData icon,
    required String label,
    required String value,
    required Color color,
  }) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: color.withOpacity(0.2),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: color.withOpacity(0.3),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: color, size: 28),
          const SizedBox(height: 12),
          Text(
            label,
            style: TextStyle(
              color: Colors.white.withOpacity(0.7),
              fontSize: 12,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            value,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 16,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFunFact(Planet planet) {
    String funFact = '';
    
    // Generate fun fact based on planet characteristics
    if (planet.jumlahBulan == 0) {
      funFact = '${planet.nama} tidak memiliki bulan alami.';
    } else if (planet.jumlahBulan == 1) {
      funFact = '${planet.nama} memiliki satu bulan alami.';
    } else if (planet.jumlahBulan > 50) {
      funFact = '${planet.nama} memiliki banyak sekali bulan! Dengan ${planet.jumlahBulan} bulan, ia adalah salah satu planet dengan sistem satelit paling kompleks.';
    } else {
      funFact = '${planet.nama} memiliki ${planet.jumlahBulan} bulan yang mengorbit di sekitarnya.';
    }

    if (planet.diameter > 100000) {
      funFact += ' Ini adalah planet raksasa gas!';
    } else if (planet.diameter < 10000) {
      funFact += ' Ini adalah planet berbatu yang relatif kecil.';
    }

    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text('💡', style: TextStyle(fontSize: 24)),
        const SizedBox(width: 12),
        Expanded(
          child: Text(
            funFact,
            style: TextStyle(
              color: Colors.white.withOpacity(0.9),
              fontSize: 14,
              height: 1.5,
            ),
          ),
        ),
      ],
    );
  }
}
