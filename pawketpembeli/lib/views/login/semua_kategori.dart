import 'package:flutter/material.dart';

class SemuaKategoriPage extends StatelessWidget {
  const SemuaKategoriPage({super.key});

  // ================================
  // GABUNGAN SEMUA PRODUK DARI SEMUA KATEGORI
  // ================================
  final List<Map<String, dynamic>> produkList = const [
    // --- PRODUK HOMEPAGE ---
    {
      "nama": "Digestive Probiotic - For Cat",
      "harga": "Rp. 43.598",
      "terjual": "230 Terjual",
      "gambar": "assets/images/probiotik.png",
    },
    {
      "nama": "Tempat Makan Kucing / Anjing - Keramik",
      "harga": "Rp. 43.598",
      "terjual": "230 Terjual",
      "gambar": "assets/images/tempat_makan.png",
    },
    {
      "nama": "Susu Kitten 20gr",
      "harga": "Rp. 8.000",
      "terjual": "230 Terjual",
      "gambar": "assets/images/kitten.png",
    },
    {
      "nama": "Adult Dog Food - Salmon",
      "harga": "Rp. 75.598",
      "terjual": "200 Terjual",
      "gambar": "assets/images/dog_food.png",
    },
    {
      "nama": "Mainan Anjing Gigitan Kunyah Plush Toy",
      "harga": "Rp. 12.500",
      "terjual": "137 Terjual",
      "gambar": "assets/images/mainan.png",
    },
    {
      "nama": "pet double bowl plastik",
      "harga": "Rp. 25.598",
      "terjual": "230 Terjual",
      "gambar": "assets/images/tempat_plastik.png",
    },
    {
      "nama": "Bedak Hamster anti gatal dan kutu",
      "harga": "Rp. 9.800",
      "terjual": "10 rb+ Terjual",
      "gambar": "assets/images/bedak_hamster.png",
    },
    {
      "nama": "DR FLICK Shampoo Kucing Anjing",
      "harga": "Rp. 25.000",
      "terjual": "5 rb+ Terjual",
      "gambar": "assets/images/shampoo.png",
    },

    // ============================
    // PRODUK KATEGORI OBAT - OBATAN
    // ============================
    {
      "nama": "PetHonesty Digestive+ Probiotic - For Cat",
      "harga": "Rp. 118.000",
      "terjual": "167 Terjual",
      "gambar": "assets/images/probiotik.png",
    },
    {
      "nama": "Calcium-phosphorus plus vitamin D",
      "harga": "Rp. 100.598",
      "terjual": "230 Terjual",
      "gambar": "assets/images/calcium_phosphorus.png",
    },
    {
      "nama": "Vitamin penggemuk kucing",
      "harga": "Rp. 43.598",
      "terjual": "230 Terjual",
      "gambar": "assets/images/vitamin.png",
    },

    // ============================
    // PRODUK KATEGORI MAKANAN
    // ============================
    {
      "nama": "Me-O Adult Tuna 1.2Kg",
      "harga": "Rp. 49.000",
      "terjual": "207 Terjual",
      "gambar": "assets/images/meo_tuna.png",
    },
    {
      "nama": "Royal Canin Kitten 2kg",
      "harga": "Rp. 180.000",
      "terjual": "90 Terjual",
      "gambar": "assets/images/royal_kitten.png",
    },
    {
      "nama": "Pro Plan Adult Cat 1.5kg",
      "harga": "Rp. 160.000",
      "terjual": "145 Terjual",
      "gambar": "assets/images/proplan.png",
    },
    {
      "nama": "SmartHeart Puppy 1kg",
      "harga": "Rp. 48.000",
      "terjual": "130 Terjual",
      "gambar": "assets/images/smartheart.png",
    },

    // ============================
    // PRODUK KATEGORI PERALATAN
    // ============================
    {
      "nama": "Tempat Minum Otomatis Anjing Kucing",
      "harga": "Rp. 55.000",
      "terjual": "198 Terjual",
      "gambar": "assets/images/tempat_minum.png",
    },
    {
      "nama": "Mangkok Double Bowl Stainless",
      "harga": "Rp. 52.000",
      "terjual": "120 Terjual",
      "gambar": "assets/images/mangkok.png",
    },
    {
      "nama": "Sikat Bulu Hewan Grooming Brush",
      "harga": "Rp. 33.000",
      "terjual": "145 Terjual",
      "gambar": "assets/images/sisir.png",
    },

    // ============================
    // PRODUK KATEGORI MAINAN
    // ============================
    {
      "nama": "Mainan Kucing Bola Lonceng",
      "harga": "Rp. 10.000",
      "terjual": "210 Terjual",
      "gambar": "assets/images/bola_kucing.png",
    },
    {
      "nama": "Mainan Tikus Plush Kucing",
      "harga": "Rp. 9.000",
      "terjual": "185 Terjual",
      "gambar": "assets/images/tikus.png",
    },
    {
      "nama": "Mainan Gantung Bell Warna",
      "harga": "Rp. 11.500",
      "terjual": "192 Terjual",
      "gambar": "assets/images/bell.png",
    },
    {
      "nama": "Mainan Anjing Tali Karet",
      "harga": "Rp. 20.000",
      "terjual": "98 Terjual",
      "gambar": "assets/images/tali.png",
    },
  ];

  // =====================================================
  // BUILD UI
  // =====================================================
  @override
  Widget build(BuildContext context) {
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
                  "Semua Kategori",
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

      body: Padding(
        padding: const EdgeInsets.all(16),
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

            return Container(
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
                      height: 150,
                      width: double.infinity,
                      fit: BoxFit.cover,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 8),
                    child: Text(
                      produk["nama"],
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w600,
                        color: Colors.black87,
                      ),
                    ),
                  ),
                  const SizedBox(height: 6),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 8),
                    child: Text(
                      produk["harga"],
                      style: const TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.bold,
                        color: Colors.redAccent,
                      ),
                    ),
                  ),
                  const SizedBox(height: 4),
                  Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 8,
                      vertical: 10,
                    ),
                    child: Text(
                      produk["terjual"],
                      style: const TextStyle(fontSize: 11, color: Colors.grey),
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
