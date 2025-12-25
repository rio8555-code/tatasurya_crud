import 'package:flutter/material.dart';
import '../models/planet.dart';
import '../services/database_service.dart';

class PlanetFormScreen extends StatefulWidget {
  final Planet? planet;
  final int? index;

  const PlanetFormScreen({
    super.key,
    this.planet,
    this.index,
  });

  @override
  State<PlanetFormScreen> createState() => _PlanetFormScreenState();
}

class _PlanetFormScreenState extends State<PlanetFormScreen> {
  final _formKey = GlobalKey<FormState>();
  final DatabaseService _db = DatabaseService();

  late TextEditingController _namaController;
  late TextEditingController _deskripsiController;
  late TextEditingController _jarakController;
  late TextEditingController _diameterController;
  late TextEditingController _bulanController;
  late TextEditingController _emojiController;

  bool get isEditing => widget.planet != null;

  // Daftar emoji planet untuk dipilih
  final List<String> _emojiOptions = [
    '🪐', '🌍', '🌎', '🌏', '🔴', '🟤', '🔵', '⚪', 
    '🟡', '🟠', '☿️', '♀️', '♂️', '♃', '♄', '⛢', '♆',
  ];

  @override
  void initState() {
    super.initState();
    _namaController = TextEditingController(text: widget.planet?.nama ?? '');
    _deskripsiController = TextEditingController(text: widget.planet?.deskripsi ?? '');
    _jarakController = TextEditingController(
      text: widget.planet?.jarakDariMatahari.toString() ?? '',
    );
    _diameterController = TextEditingController(
      text: widget.planet?.diameter.toString() ?? '',
    );
    _bulanController = TextEditingController(
      text: widget.planet?.jumlahBulan.toString() ?? '',
    );
    _emojiController = TextEditingController(
      text: widget.planet?.gambarUrl ?? '🪐',
    );
  }

  @override
  void dispose() {
    _namaController.dispose();
    _deskripsiController.dispose();
    _jarakController.dispose();
    _diameterController.dispose();
    _bulanController.dispose();
    _emojiController.dispose();
    super.dispose();
  }

  void _simpan() async {
    if (_formKey.currentState!.validate()) {
      final planet = Planet(
        nama: _namaController.text.trim(),
        deskripsi: _deskripsiController.text.trim(),
        jarakDariMatahari: double.parse(_jarakController.text),
        diameter: double.parse(_diameterController.text),
        jumlahBulan: int.parse(_bulanController.text),
        gambarUrl: _emojiController.text,
      );

      if (isEditing) {
        await _db.updatePlanet(widget.index!, planet);
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text('${planet.nama} berhasil diupdate'),
              backgroundColor: Colors.green,
            ),
          );
        }
      } else {
        await _db.tambahPlanet(planet);
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text('${planet.nama} berhasil ditambahkan'),
              backgroundColor: Colors.green,
            ),
          );
        }
      }

      if (mounted) {
        Navigator.pop(context);
      }
    }
  }

  void _showEmojiPicker() {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.indigo[800],
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) {
        return Container(
          padding: const EdgeInsets.all(20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Pilih Emoji Planet',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 16),
              Wrap(
                spacing: 12,
                runSpacing: 12,
                children: _emojiOptions.map((emoji) {
                  return GestureDetector(
                    onTap: () {
                      setState(() {
                        _emojiController.text = emoji;
                      });
                      Navigator.pop(context);
                    },
                    child: Container(
                      width: 50,
                      height: 50,
                      decoration: BoxDecoration(
                        color: _emojiController.text == emoji
                            ? Colors.orange
                            : Colors.white.withOpacity(0.2),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Center(
                        child: Text(
                          emoji,
                          style: const TextStyle(fontSize: 28),
                        ),
                      ),
                    ),
                  );
                }).toList(),
              ),
              const SizedBox(height: 20),
            ],
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(isEditing ? 'Edit Planet' : 'Tambah Planet'),
        backgroundColor: Colors.indigo[900],
        foregroundColor: Colors.white,
        elevation: 0,
      ),
      backgroundColor: Colors.indigo[900],
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // Emoji Picker
              Center(
                child: GestureDetector(
                  onTap: _showEmojiPicker,
                  child: Container(
                    width: 100,
                    height: 100,
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.2),
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(
                        color: Colors.orange,
                        width: 2,
                      ),
                    ),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          _emojiController.text,
                          style: const TextStyle(fontSize: 48),
                        ),
                        Text(
                          'Tap untuk ubah',
                          style: TextStyle(
                            color: Colors.white.withOpacity(0.6),
                            fontSize: 10,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 24),

              // Nama Planet
              _buildTextField(
                controller: _namaController,
                label: 'Nama Planet',
                icon: Icons.public,
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'Nama planet harus diisi';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16),

              // Deskripsi
              _buildTextField(
                controller: _deskripsiController,
                label: 'Deskripsi',
                icon: Icons.description,
                maxLines: 3,
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'Deskripsi harus diisi';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16),

              // Jarak dari Matahari
              _buildTextField(
                controller: _jarakController,
                label: 'Jarak dari Matahari (juta km)',
                icon: Icons.straighten,
                keyboardType: TextInputType.number,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Jarak harus diisi';
                  }
                  if (double.tryParse(value) == null) {
                    return 'Masukkan angka yang valid';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16),

              // Diameter
              _buildTextField(
                controller: _diameterController,
                label: 'Diameter (km)',
                icon: Icons.circle_outlined,
                keyboardType: TextInputType.number,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Diameter harus diisi';
                  }
                  if (double.tryParse(value) == null) {
                    return 'Masukkan angka yang valid';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16),

              // Jumlah Bulan
              _buildTextField(
                controller: _bulanController,
                label: 'Jumlah Bulan',
                icon: Icons.nights_stay,
                keyboardType: TextInputType.number,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Jumlah bulan harus diisi';
                  }
                  if (int.tryParse(value) == null) {
                    return 'Masukkan angka bulat yang valid';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 32),

              // Tombol Simpan
              ElevatedButton(
                onPressed: _simpan,
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.orange,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                child: Text(
                  isEditing ? 'Update Planet' : 'Simpan Planet',
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildTextField({
    required TextEditingController controller,
    required String label,
    required IconData icon,
    int maxLines = 1,
    TextInputType keyboardType = TextInputType.text,
    String? Function(String?)? validator,
  }) {
    return TextFormField(
      controller: controller,
      maxLines: maxLines,
      keyboardType: keyboardType,
      style: const TextStyle(color: Colors.white),
      decoration: InputDecoration(
        labelText: label,
        labelStyle: TextStyle(color: Colors.white.withOpacity(0.7)),
        prefixIcon: Icon(icon, color: Colors.orange),
        filled: true,
        fillColor: Colors.white.withOpacity(0.1),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide.none,
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(
            color: Colors.white.withOpacity(0.2),
          ),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(
            color: Colors.orange,
            width: 2,
          ),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(
            color: Colors.red,
          ),
        ),
        focusedErrorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(
            color: Colors.red,
            width: 2,
          ),
        ),
        errorStyle: const TextStyle(color: Colors.redAccent),
      ),
      validator: validator,
    );
  }
}
