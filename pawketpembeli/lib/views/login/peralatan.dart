import 'package:flutter/material.dart';

class KategoriPeralatanPage extends StatelessWidget {
  const KategoriPeralatanPage({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Map<String, String>> peralatanList = [
      {
        "nama": "Tempat Makan Kucing/Anjing Bahan Keramik",
        "harga": "Rp. 43.598",
        "terjual": "230 Terjual",
        "gambar": "assets/images/tempat_makan_single.png",
      },
      {
        "nama": "Tempat Makan Kucing/Anjing Bahan Keramik Double",
        "harga": "Rp. 52.000",
        "terjual": "150 Terjual",
        "gambar": "assets/images/tempat_makan.png",
      },
      {
        "nama": "Tempat Makan Kucing/Anjing Bahan Stainless",
        "harga": "Rp. 19.800",
        "terjual": "87 Terjual",
        "gambar": "assets/images/stainless.png",
      },
      {
        "nama": "Tempat Makan Otomatis",
        "harga": "Rp. 89.000",
        "terjual": "210 Terjual",
        "gambar": "assets/images/otomatis1.png",
      },
      {
        "nama": "Pet Double Bowl Plastik",
        "harga": "Rp. 14.556",
        "terjual": "320 Terjual",
        "gambar": "assets/images/tempat_plastik.png",
      },
      {
        "nama": "Tempat Makan Kucing/Anjing Otomatis",
        "harga": "Rp. 28.900",
        "terjual": "175 Terjual",
        "gambar": "assets/images/otomatis2.png",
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
                  "Peralatan",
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
          itemCount: peralatanList.length,
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            mainAxisSpacing: 14,
            crossAxisSpacing: 14,
            childAspectRatio: 0.72,
          ),
          itemBuilder: (context, index) {
            final item = peralatanList[index];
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
