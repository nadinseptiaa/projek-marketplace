import 'package:flutter/material.dart';

class RiwayatPemesananPage extends StatelessWidget {
  const RiwayatPemesananPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffF5EDE4),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // ===== HEADER =====
              Row(
                children: [
                  GestureDetector(
                    onTap: () => Navigator.pop(context),
                    child: Container(
                      padding: const EdgeInsets.all(8),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: const Icon(Icons.arrow_back),
                    ),
                  ),
                  const SizedBox(width: 12),
                  const Text(
                    "Riwayat Pemesanan",
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                  ),
                ],
              ),

              const SizedBox(height: 20),

              // ===== CARD TOKO 1 =====
              orderCard(
                shopName: "Luckypetshop",
                products: [
                  OrderProduct(
                    image: "assets/images/kitten.png",
                    title:
                        "Susu Kucing 20gr Growsy Milk Kitten Cat 20 gram Baby Milk 1 Sachet",
                    price: "Rp. 5.000",
                  ),
                  OrderProduct(
                    image: "assets/images/tempat_makan.png",
                    title:
                        "Mangkok MangkuK Keramik Anabul Makan Minum Anjing Kucing",
                    price: "Rp. 43.598",
                  ),
                ],
                total: "Rp. 51.598",
              ),

              const SizedBox(height: 25),

              // ===== CARD TOKO 2 =====
              orderCard(
                shopName: "Luckypetshop",
                products: [
                  OrderProduct(
                    image: "assets/images/sisir.png",
                    title:
                        "Sisir Grooming Pencet Kucing Anjing - Pet Grooming Brush",
                    price: "Rp. 35.880",
                  ),
                  OrderProduct(
                    image: "assets/images/mangkok.png",
                    title: "Tempat Makan Kucing/Anjing Bahan Keramik",
                    price: "Rp. 19.598",
                  ),
                ],
                total: "Rp. 55.478",
              ),
            ],
          ),
        ),
      ),
    );
  }

  // ==== KOMPONEN CARD TOKO ====
  Widget orderCard({
    required String shopName,
    required List<OrderProduct> products,
    required String total,
  }) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xffE6F6F5),
        borderRadius: BorderRadius.circular(12),
        boxShadow: const [
          BoxShadow(color: Colors.black12, blurRadius: 4, offset: Offset(0, 2)),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // ===== NAMA TOKO =====
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                shopName,
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                ),
              ),
              const Icon(Icons.arrow_forward_ios, size: 14),
            ],
          ),

          const SizedBox(height: 12),

          // ===== LIST PRODUK =====
          Column(
            children: products
                .map(
                  (p) => Padding(
                    padding: const EdgeInsets.only(bottom: 16),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // GAMBAR PRODUK
                        Container(
                          width: 80,
                          height: 80,
                          decoration: BoxDecoration(
                            image: DecorationImage(
                              image: AssetImage(p.image),
                              fit: BoxFit.cover,
                            ),
                            borderRadius: BorderRadius.circular(8),
                          ),
                        ),

                        const SizedBox(width: 12),

                        // DETAIL PRODUK
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                p.title,
                                style: const TextStyle(fontSize: 13),
                              ),
                              const SizedBox(height: 4),
                              Text(
                                p.price,
                                style: const TextStyle(
                                  fontWeight: FontWeight.bold,
                                  color: Colors.red,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                )
                .toList(),
          ),

          // ===== TOTAL =====
          Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              Text(
                "Total ${products.length} produk : $total",
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
            ],
          ),

          const SizedBox(height: 10),

          // ===== TOMBOL BELI LAGI =====
          Align(
            alignment: Alignment.centerRight,
            child: ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.white,
                foregroundColor: Colors.black,
                elevation: 2,
                padding: const EdgeInsets.symmetric(
                  horizontal: 20,
                  vertical: 10,
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
              onPressed: () {},
              child: const Text("Beli lagi"),
            ),
          ),
        ],
      ),
    );
  }
}

class OrderProduct {
  final String image;
  final String title;
  final String price;

  OrderProduct({required this.image, required this.title, required this.price});
}
