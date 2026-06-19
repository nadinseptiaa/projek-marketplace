import 'package:flutter/material.dart';

class KategoriPerawatanPage extends StatelessWidget {
  const KategoriPerawatanPage({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Map<String, String>> perawatanList = [
      {
        "nama": "Sisir Grooming Pencet Kucing Anjing - Pet Grooming Brush",
        "harga": "Rp. 35.880",
        "terjual": "20 Terjual",
        "gambar": "assets/images/sisir.png",
      },
      {
        "nama": "DR FLICK Shampoo Kucing Anjing Shampo Kutu Jamur",
        "harga": "Rp. 25.000",
        "terjual": "5RB+ Terjual",
        "gambar": "assets/images/shampoo.png",
      },
      {
        "nama": "MATIKUTU Obat Anti Kutu Pembasmi Kutu Kucing",
        "harga": "Rp. 47.500",
        "terjual": "679 Terjual",
        "gambar": "assets/images/obat_kutu.png",
      },
      {
        "nama": "Bedak Hamster Anti Gatal dan Kutu",
        "harga": "Rp. 9.800",
        "terjual": "10RB+ Terjual",
        "gambar": "assets/images/bedak_hamster.png",
      },
      {
        "nama": "2 in 1 Pet Gunting Kuku Kucing Pemotong Kuku Anjing",
        "harga": "Rp. 12.300",
        "terjual": "140 Terjual",
        "gambar": "assets/images/gunting_kuku.png",
      },
      {
        "nama": "Sugar Glider Toothbrush Dental Stick Untuk Gigi Bersih",
        "harga": "Rp. 18.600",
        "terjual": "230 Terjual",
        "gambar": "assets/images/toothbrush.png",
      },
    ];

    return Scaffold(
      backgroundColor: const Color(0xFFFFFAF5),
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(70),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 15),
          decoration: const BoxDecoration(
            color: Color(0xFFFFFAF5),
            boxShadow: [
              BoxShadow(
                color: Colors.black12,
                offset: Offset(0, 2),
                blurRadius: 4,
              ),
            ],
          ),
          child: SafeArea(
            child: Row(
              children: [
                GestureDetector(
                  onTap: () => Navigator.pop(context),
                  child: Container(
                    padding: const EdgeInsets.all(8),
                    decoration: const BoxDecoration(
                      color: Color(0xFFFFE9A9),
                      shape: BoxShape.circle,
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black26,
                          offset: Offset(2, 2),
                          blurRadius: 3,
                        ),
                      ],
                    ),
                    child: const Icon(
                      Icons.arrow_back_ios_new,
                      color: Colors.brown,
                      size: 18,
                    ),
                  ),
                ),
                const SizedBox(width: 16),
                const Text(
                  "Perawatan",
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Colors.brown,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),

      // Body
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8),
        child: GridView.builder(
          itemCount: perawatanList.length,
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            mainAxisSpacing: 14,
            crossAxisSpacing: 14,
            childAspectRatio: 0.72,
          ),
          itemBuilder: (context, index) {
            final item = perawatanList[index];
            return Container(
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(18),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black12.withOpacity(0.05),
                    blurRadius: 4,
                    offset: const Offset(0, 2),
                  ),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Gambar Produk
                  ClipRRect(
                    borderRadius: const BorderRadius.vertical(
                      top: Radius.circular(18),
                    ),
                    child: Image.asset(
                      item["gambar"]!,
                      height: 150,
                      width: double.infinity,
                      fit: BoxFit.cover,
                      errorBuilder: (context, error, stackTrace) => Container(
                        height: 150,
                        color: const Color(0xFFE0E0E0),
                        alignment: Alignment.center,
                        child: const Icon(
                          Icons.image_not_supported,
                          color: Colors.grey,
                        ),
                      ),
                    ),
                  ),
                  // Detail Produk
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          item["nama"]!,
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(
                            fontSize: 13,
                            fontWeight: FontWeight.w600,
                            color: Colors.black87,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          item["harga"]!,
                          style: const TextStyle(
                            color: Colors.redAccent,
                            fontWeight: FontWeight.bold,
                            fontSize: 13,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          item["terjual"]!,
                          style: const TextStyle(
                            fontSize: 11,
                            color: Colors.grey,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}
