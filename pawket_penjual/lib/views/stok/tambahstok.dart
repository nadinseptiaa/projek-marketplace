import 'package:flutter/material.dart';
import 'package:flutter_application_1/views/kategori/masukkanproduk.dart';
import 'package:flutter_application_1/views/login/profil.dart';

class StokBarang extends StatelessWidget {
  const StokBarang({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Map<String, String>> stokBarang = [
      {
        "image": "assets/images/royal_canin.png",
        "title": "royal canin up to 10 month old...",
        "price": "Rp. 43.598",
        "stok": "50 pcs",
      },
      {
        "image": "assets/images/rabit.png",
        "title": "rabbit feed makanan kelinci 20kg.",
        "price": "Rp. 15.000",
        "stok": "30 pcs",
      },
      {
        "image": "assets/images/whiskas.png",
        "title": "Whiskas Adult Junior Pouch Sachet 85 Gram Makan...",
        "price": "Rp. 6.460",
        "stok": "100 pcs",
      },
      {
        "image": "assets/images/dog_food.png",
        "title": "Pedigree Adult Dog Food Makanan Anjing 1.5Kg",
        "price": "Rp. 75.598",
        "stok": "60 pcs",
      },
      {
        "image": "assets/images/meo_tuna.png",
        "title": "Me-o makanan kucing...",
        "price": "Rp. 35.598",
        "stok": "50 pcs",
      },
      {
        "image": "assets/images/whiskas_pouch.png",
        "title": "Pedigree Adult Dog Food Makanan Anjing 1.5Kg",
        "price": "Rp. 75.598",
        "stok": "70 pcs",
      },
    ];

    return Scaffold(
      backgroundColor: const Color(0xffF5EFE6),
      body: SafeArea(
        child: Column(
          children: [
            // 🔹 HEADER
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 15),
              child: Row(
                children: [
                  Container(
                    decoration: const BoxDecoration(
                      color: Color(0xffFFEEAA),
                      shape: BoxShape.circle,
                    ),
                    padding: const EdgeInsets.all(2),
                    child: IconButton(
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => ProfilePage(),
                          ),
                        );
                      },
                      icon: Icon(Icons.arrow_back_ios),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Text(
                    "Stok barang",
                    style: TextStyle(
                      fontWeight: FontWeight.w700,
                      fontSize: 20,
                      color: Colors.black,
                    ),
                  ),
                ],
              ),
            ),

            // 🔸 GRID PRODUK
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(horizontal: 18),
                child: Wrap(
                  spacing: 15,
                  runSpacing: 15,
                  children: stokBarang.map((item) {
                    return Container(
                      width: MediaQuery.of(context).size.width * 0.42,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(15),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.05),
                            blurRadius: 5,
                            offset: const Offset(0, 2),
                          ),
                        ],
                      ),
                      child: Padding(
                        padding: const EdgeInsets.all(8),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            ClipRRect(
                              borderRadius: BorderRadius.circular(10),
                              child: Image.asset(
                                item["image"]!,
                                height: 90,
                                width: double.infinity,
                                fit: BoxFit.cover,
                              ),
                            ),
                            const SizedBox(height: 6),
                            Text(
                              item["title"]!,
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                              style: TextStyle(
                                fontSize: 12,
                                fontWeight: FontWeight.w400,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              item["price"]!,
                              style: TextStyle(
                                fontSize: 13,
                                fontWeight: FontWeight.bold,
                                color: Colors.red,
                              ),
                            ),
                            const SizedBox(height: 2),
                            Text(
                              item["stok"]!,
                              style: TextStyle(
                                fontSize: 11,
                                color: Colors.black54,
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
                  }).toList(),
                ),
              ),
            ),

            // 🔘 TOMBOL TAMBAH STOK
            Container(
              width: double.infinity,
              margin: const EdgeInsets.only(
                top: 10,
                left: 18,
                right: 18,
                bottom: 18,
              ),
              child: ElevatedButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => MasukkanProduk()),
                  );
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xffFFEEAA),
                  elevation: 2,
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
                child: Text(
                  "Tambah Stok",
                  style: TextStyle(
                    fontWeight: FontWeight.w600,
                    fontSize: 15,
                    color: Colors.black,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
