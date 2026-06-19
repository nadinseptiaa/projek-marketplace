import 'package:flutter/material.dart';
import 'package:pawketpembeli/views/deskripsi_produk/bedak_hamster.dart';
import 'package:pawketpembeli/views/deskripsi_produk/calcium_phosphorus.dart';
import 'package:pawketpembeli/views/deskripsi_produk/dog_food.dart';
import 'package:pawketpembeli/views/deskripsi_produk/kitten.dart';
import 'package:pawketpembeli/views/deskripsi_produk/probiotik.dart';
import 'package:pawketpembeli/views/deskripsi_produk/shampoo.dart';
import 'package:pawketpembeli/views/deskripsi_produk/tempat_makan.dart';
import 'package:pawketpembeli/views/deskripsi_produk/tempat_plastik.dart';
import 'package:pawketpembeli/views/deskripsi_produk/toy.dart';

// IMPORT semua deskripsi produk

class ProfilPenjualPage extends StatelessWidget {
  const ProfilPenjualPage({super.key});

  final List<Map<String, dynamic>> produkList = const [
    {
      "nama": "Digestive Probiotic - For Cat",
      "harga": "Rp. 118.000",
      "terjual": "167 Terjual",
      "gambar": "assets/images/probiotik.png",
      "page": "probiotik",
    },
    {
      "nama": "Tempat Makan Kucing/Anjing Keramik",
      "harga": "Rp. 43.598",
      "terjual": "230 Terjual",
      "gambar": "assets/images/tempat_makan.png",
      "page": "tempat_makan",
    },
    {
      "nama": "Susu Kitten 20gr",
      "harga": "Rp. 8.000",
      "terjual": "230 Terjual",
      "gambar": "assets/images/kitten.png",
      "page": "kitten",
    },
    {
      "nama": "Adult Dog Food - Salmon",
      "harga": "Rp. 75.598",
      "terjual": "200 Terjual",
      "gambar": "assets/images/dog_food.png",
      "page": "dog_food",
    },
    {
      "nama": "Mainan Anjing Gigitan kunyah Chew Plush toy...",
      "harga": "Rp. 12.500",
      "terjual": "137 Terjual",
      "gambar": "assets/images/mainan.png",
      "page": "toy",
    },
    {
      "nama": "pet double bowl plastik",
      "harga": "Rp. 25.598",
      "terjual": "230 Terjual",
      "gambar": "assets/images/tempat_plastik.png",
      "page": "tempat_plastik",
    },
    {
      "nama": "Bedak Hamster anti gatal",
      "harga": "Rp. 9.800",
      "terjual": "10 rb+ Terjual",
      "gambar": "assets/images/bedak_hamster.png",
      "page": "bedak",
    },
    {
      "nama": "DR FLICK Shampoo Kucing Anjing",
      "harga": "Rp. 25.000",
      "terjual": "5 rb+ Terjual",
      "gambar": "assets/images/shampoo.png",
      "page": "shampoo",
    },
    {
      "nama": "Calcium-phosphorus plus vitamin D",
      "harga": "Rp. 100.598",
      "terjual": "230 Terjual",
      "gambar": "assets/images/calcium_phosphorus.png",
      "page": "calcium",
    },
  ];

  // Fungsi buka halaman sesuai produk
  Widget? _openProductPage(String page) {
    switch (page) {
      case "probiotik":
        return const ProbiotikPage();
      case "tempat_makan":
        return const TempatMakanPage();
      case "kitten":
        return const KittenPage();
      case "dog_food":
        return const DogFoodPage();
      case "toy":
        return const ToyPage();
      case "tempat_plastik":
        return const TempatPlastikPage();
      case "bedak":
        return const BedakHamsterPage();
      case "shampoo":
        return const ShampooPage();
      case "calcium":
        return const CalciumPhosphorusPage();
    }
    return null;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFFFAF5),

      body: SafeArea(
        child: Column(
          children: [
            // ===========================
            // HEADER PROFIL
            // ===========================
            SizedBox(
              height: 220,
              width: double.infinity,
              child: Stack(
                children: [
                  Positioned.fill(
                    child: Image.asset(
                      "assets/images/background.png",
                      fit: BoxFit.cover,
                    ),
                  ),

                  Positioned(
                    top: 12,
                    left: 12,
                    child: GestureDetector(
                      onTap: () => Navigator.pop(context),
                      child: const Icon(
                        Icons.arrow_back_ios_new,
                        color: Colors.brown,
                        size: 22,
                      ),
                    ),
                  ),

                  const Positioned(
                    top: 12,
                    right: 12,
                    child: Icon(Icons.person_add_alt_1, color: Colors.brown),
                  ),

                  Positioned.fill(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        CircleAvatar(
                          radius: 38,
                          backgroundColor: Colors.white,
                          child: Icon(
                            Icons.person,
                            color: Colors.amber,
                            size: 40,
                          ),
                        ),
                        const SizedBox(height: 10),
                        const Text(
                          "Luckypetshop",
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                            color: Colors.brown,
                          ),
                        ),
                        const Text(
                          "Online",
                          style: TextStyle(
                            color: Colors.green,
                            fontSize: 14,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            // ===========================
            // GRID PRODUK
            // ===========================
            Expanded(
              child: Padding(
                padding: const EdgeInsets.all(12),
                child: GridView.builder(
                  itemCount: produkList.length,
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    mainAxisSpacing: 16,
                    crossAxisSpacing: 16,
                    childAspectRatio: 0.68,
                  ),
                  itemBuilder: (context, index) {
                    final produk = produkList[index];

                    return GestureDetector(
                      onTap: () {
                        final page = _openProductPage(produk["page"]);
                        if (page != null) {
                          Navigator.push(
                            context,
                            MaterialPageRoute(builder: (_) => page),
                          );
                        }
                      },
                      child: Container(
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(15),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.grey.withOpacity(0.2),
                              blurRadius: 4,
                              offset: const Offset(2, 4),
                            ),
                          ],
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            ClipRRect(
                              borderRadius: const BorderRadius.vertical(
                                top: Radius.circular(15),
                              ),
                              child: Image.asset(
                                produk["gambar"],
                                height: 140,
                                width: double.infinity,
                                fit: BoxFit.cover,
                              ),
                            ),
                            Padding(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 8,
                                vertical: 6,
                              ),
                              child: Text(
                                produk["nama"],
                                maxLines: 2,
                                overflow: TextOverflow.ellipsis,
                                style: const TextStyle(
                                  fontSize: 13,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ),
                            Padding(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 8,
                              ),
                              child: Text(
                                produk["harga"],
                                style: const TextStyle(
                                  color: Colors.redAccent,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                            Padding(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 8,
                                vertical: 4,
                              ),
                              child: Text(
                                produk["terjual"],
                                style: const TextStyle(
                                  fontSize: 11,
                                  color: Colors.grey,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
