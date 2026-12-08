import 'package:flutter/material.dart';

void main() => runApp(const UmkmKulinerApp());

class UmkmKulinerApp extends StatelessWidget {
  const UmkmKulinerApp({super.key});

  @override
  Widget build(BuildContext context) {
    
    const seed = Color(0xFF006A60);

    return MaterialApp(
      title: 'Kuliner Khas Medan',
      debugShowCheckedModeBanner: false,
      themeMode: ThemeMode.dark,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: seed,
          brightness: Brightness.light,
        ),
      ),
      darkTheme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: seed,
          brightness: Brightness.dark,
        ),
      ),
      home: const HalamanMenuUmkm(),
    );
  }
}

class HalamanMenuUmkm extends StatelessWidget {
  const HalamanMenuUmkm({super.key});

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    // Data daftar 4 menu kuliner Medan
    final List<({String nama, String harga, String kategori})> daftarMenu = [
      (nama: 'Bika Ambon Zulaikha', harga: 'Rp85.000', kategori: 'Kue Tradisional'),
      (nama: 'Bolu Meranti Keju', harga: 'Rp95.000', kategori: 'Oleh-Oleh'),
      (nama: 'Pancake Durian Medan', harga: 'Rp110.000', kategori: 'Dessert'),
      (nama: 'Lontong Kak Lin', harga: 'Rp25.000', kategori: 'Sarapan'),
    ];

    return Scaffold(
      // Komponen Material 3 (1): AppBar
      appBar: AppBar(
        title: const Text('UMKM Kuliner Medan'),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Spesifikasi 2: Bagian kepala berisi gambar/aset/ikon, nama usaha, dan deskripsi singkat
            Center(
              child: CircleAvatar(
                radius: 48,
                backgroundColor: colorScheme.primaryContainer,
                child: Icon(
                  Icons.restaurant_menu,
                  size: 48,
                  color: colorScheme.onPrimaryContainer,
                ),
              ),
            ),
            const SizedBox(height: 12),
            Text(
              'Dapur Melayu & Kuliner Medan',
              textAlign: TextAlign.center,
              style: textTheme.headlineSmall?.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 6),
            Text(
              'Menyajikan aneka kuliner autentik dan oleh-oleh khas Kota Medan dengan cita rasa resep turun-temurun.',
              textAlign: TextAlign.center,
              style: textTheme.bodyMedium?.copyWith(
                color: colorScheme.onSurfaceVariant,
              ),
            ),
            const SizedBox(height: 20),

            // Spesifikasi 2: Bagian kontak memakai Card + ListTile (minimal 3 baris)
            // Komponen Material 3 (2 & 3): Card & ListTile
            Card(
              elevation: 1,
              child: Column(
                children: [
                  ListTile(
                    leading: Icon(Icons.location_on, color: colorScheme.primary),
                    title: const Text('Alamat Usaha'),
                    subtitle: const Text('Jl. Mojopahit No. 45, Medan Petisah'),
                  ),
                  const Divider(height: 1),
                  ListTile(
                    leading: Icon(Icons.phone, color: colorScheme.primary),
                    title: const Text('Telepon / WhatsApp'),
                    subtitle: const Text('+62 812-6000-4243'),
                  ),
                  const Divider(height: 1),
                  ListTile(
                    leading: Icon(Icons.access_time, color: colorScheme.primary),
                    title: const Text('Jam Operasional'),
                    subtitle: const Text('Setiap Hari, 08.00 – 21.00 WIB'),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),

            Text(
              'Daftar Menu Unggulan',
              style: textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),

            // Spesifikasi 3: Daftar minimal 4 menu menggunakan widget buatan sendiri KartuMenu
            for (final item in daftarMenu)
              KartuMenu(
                nama: item.nama,
                harga: item.harga,
                kategori: item.kategori,
              ),
          ],
        ),
      ),
    );
  }
}

// Spesifikasi 3: Widget buatan sendiri KartuMenu (Stateless)
// dengan parameter nama, harga, kategori (Chip)
class KartuMenu extends StatelessWidget {
  final String nama;
  final String harga;
  final String kategori;

  const KartuMenu({
    super.key,
    required this.nama,
    required this.harga,
    required this.kategori,
  });

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    nama,
                    style: textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    harga,
                    style: textTheme.bodyLarge?.copyWith(
                      color: colorScheme.primary,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 8),
                  // Komponen Material 3 (4): Chip
                  Chip(
                    label: Text(kategori),
                    visualDensity: VisualDensity.compact,
                  ),
                ],
              ),
            ),
            // Spesifikasi 4: Tombol favorit berupa widget Stateful kecil
            TombolFavorit(namaMenu: nama),
          ],
        ),
      ),
    );
  }
}

// Spesifikasi 4: Widget Stateful kecil untuk ikon hati & menampilkan SnackBar
class TombolFavorit extends StatefulWidget {
  final String namaMenu;

  const TombolFavorit({super.key, required this.namaMenu});

  @override
  State<TombolFavorit> createState() => _TombolFavoritState();
}

class _TombolFavoritState extends State<TombolFavorit> {
  bool _isFavorit = false;

  void _toggleFavorit() {
    setState(() {
      _isFavorit = !_isFavorit;
    });

    ScaffoldMessenger.of(context).hideCurrentSnackBar();
    // Komponen Material 3 (5): SnackBar
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          _isFavorit
              ? '${widget.namaMenu} ditambahkan ke favorit'
              : '${widget.namaMenu} dihapus dari favorit',
        ),
        duration: const Duration(seconds: 2),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    // Komponen Material 3 (6): IconButton
    return IconButton(
      onPressed: _toggleFavorit,
      tooltip: 'Tandai Favorit',
      icon: Icon(
        _isFavorit ? Icons.favorite : Icons.favorite_border,
        color: _isFavorit ? colorScheme.error : colorScheme.onSurfaceVariant,
      ),
    );
  }
}