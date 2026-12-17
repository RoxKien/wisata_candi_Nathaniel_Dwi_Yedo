import 'package:flutter/material.dart';
import 'package:wisata_candi/models/candi.dart';
import 'package:wisata_candi/screen/detail_screen.dart';

class ItemCard extends StatelessWidget {
  const ItemCard({super.key, required this.candi});
  //TODO: 1. Deklarasi Variabel yang dibutuhkan dan pasang pada konstruktor
  final Candi candi;

  @override
  Widget build(BuildContext context) {
    // TODO: 6. Implementasi Routing ke Detail Screen

    return InkWell(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => DetailScreen(candi: candi)),
        );
      },
      child: Card(
        // TODO: 2. Tetapkan Parameter shape, margin, dan elevation dari cari
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadiusGeometry.circular(15),
        ),
        margin: EdgeInsets.all(4),
        elevation: 1,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // TODO: 3. Buat Image sebagai anak dari Column
            Expanded(
              // TODO: 7. implementasi Hero Animation
              child: Hero(
                tag: candi.imageAsset,
                child: ClipRRect(
                  borderRadius: BorderRadiusGeometry.circular(15),
                  child: Image.asset(
                    candi.imageAsset,
                    width: double.infinity,
                    fit: BoxFit.cover,
                  ),
                ),
              ),
            ),

            // TODO: 4. Buat Text sebagai anak dari column
            Padding(
              padding: const EdgeInsets.only(left: 16, top: 8),
              child: Text(
                '${candi.name}',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
              ),
            ),

            // TODO: 5. Buat Text sebagai anak dari column
            Padding(
              padding: const EdgeInsets.only(left: 16, bottom: 8),
              child: Text('${candi.type}', style: TextStyle(fontSize: 12)),
            ),
          ],
        ),
      ),
    );
  }
}
