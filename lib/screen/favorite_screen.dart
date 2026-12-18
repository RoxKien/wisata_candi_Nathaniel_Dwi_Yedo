import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:wisata_candi/screen/detail_screen.dart';

import '../data/candi_data.dart';
import '../models/candi.dart';
import '../screen/detail_screen.dart';

class FavoriteScreen extends StatefulWidget {
  const FavoriteScreen({super.key});

  @override
  State<FavoriteScreen> createState() => _FavoriteScreenState();
}

class _FavoriteScreenState extends State<FavoriteScreen> {
  List<Candi> favoriteCandis = [];
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    loadFavorites();
  }

  // SESUAIKAN: key favorit harus sama dengan yang dipakai di halaman detail
  String favoriteKey(Candi candi) => 'favorite_${candi.name}';

  Future<void> loadFavorites() async {
    final prefs = await SharedPreferences.getInstance();

    // SESUAIKAN: 'candiList' = nama list data candi kamu
    final result = candiList.where((candi) {
      return prefs.getBool(favoriteKey(candi)) ?? false;
    }).toList();

    if (!mounted) return;

    setState(() {
      favoriteCandis = result;
      isLoading = false;
    });
  }

  Future<void> removeFavorite(Candi candi) async {
    final prefs = await SharedPreferences.getInstance();

    await prefs.setBool(favoriteKey(candi), false);

    if (!mounted) return;

    setState(() {
      favoriteCandis.remove(candi);
    });

    ScaffoldMessenger.of(context).hideCurrentSnackBar();
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('${candi.name} dihapus dari favorit'),
        duration: const Duration(seconds: 3),
        action: SnackBarAction(
          label: 'Batal',
          onPressed: () async {
            await prefs.setBool(favoriteKey(candi), true);
            await loadFavorites();
          },
        ),
      ),
    );
  }

  Future<void> openDetail(Candi candi) async {
    await Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => DetailScreen(candi: candi)),
    );

    // Muat ulang, siapa tahu favorit dihapus di halaman detail
    if (!mounted) return;
    await loadFavorites();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Favorit', style: TextStyle(color: Colors.white)),
        backgroundColor: Colors.deepPurple,
        foregroundColor: Colors.white,
      ),
      body: isLoading
          ? const Center(child: CircularProgressIndicator())
          : favoriteCandis.isEmpty
          ? const Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(Icons.favorite_border, size: 64, color: Colors.grey),
                  SizedBox(height: 16),
                  Text(
                    'Belum ada candi favorit',
                    style: TextStyle(fontSize: 16, color: Colors.grey),
                  ),
                ],
              ),
            )
          : GridView.builder(
              padding: const EdgeInsets.all(8),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2, // Jumlah kolom grid (2 kolom)
                crossAxisSpacing: 8, // Jarak horizontal antar card
                mainAxisSpacing: 8, // Jarak vertikal antar card
                childAspectRatio: 0.98, // Rasio lebar : tinggi card
              ),
              itemCount: favoriteCandis.length,
              itemBuilder: (context, index) {
                final candi = favoriteCandis[index];
                return Card(
                  clipBehavior: Clip.antiAlias,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: InkWell(
                    onTap: () => openDetail(candi),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Gambar Candi di bagian atas
                        Expanded(
                          child: Padding(
                            padding: const EdgeInsets.all(1),
                            child: ClipRRect(
                              borderRadius: BorderRadius.circular(12),
                              child: Hero(
                                tag: candi.imageAsset,
                                child: Image.asset(
                                  candi.imageAsset,
                                  width: double.infinity,
                                  fit: BoxFit.cover,
                                ),
                              ),
                            ),
                          ),
                        ),
                        // Informasi nama, lokasi, dan tombol hapus favorit
                        Padding(
                          padding: const EdgeInsets.fromLTRB(10, 8, 4, 8),
                          child: Row(
                            children: [
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      candi.name,
                                      maxLines: 1,
                                      overflow: TextOverflow.ellipsis,
                                      style: const TextStyle(
                                        fontSize: 14,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                    const SizedBox(height: 2),
                                    Text(
                                      candi.location,
                                      maxLines: 1,
                                      overflow: TextOverflow.ellipsis,
                                      style: const TextStyle(
                                        fontSize: 12,
                                        color: Colors.grey,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              IconButton(
                                padding: EdgeInsets.zero,
                                constraints: const BoxConstraints(),
                                onPressed: () => removeFavorite(candi),
                                icon: const Icon(
                                  Icons.favorite,
                                  color: Colors.red,
                                  size: 22,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
    );
  }
}