import 'package:flutter/material.dart';

class CalciumPhosphorusPage extends StatelessWidget {
  const CalciumPhosphorusPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFFFAF5),

      // ==========================
      //  BOTTOM NAVIGATION
      // ==========================
      bottomNavigationBar: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        decoration: const BoxDecoration(
          color: Colors.white,
          boxShadow: [
            BoxShadow(
              color: Colors.black12,
              offset: Offset(0, -2),
              blurRadius: 4,
            ),
          ],
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Expanded(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: const [
                  Icon(Icons.chat_bubble_outline),
                  SizedBox(height: 4),
                  Text("Chat", style: TextStyle(fontSize: 12)),
                ],
              ),
            ),

            Expanded(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: const [
                  Icon(Icons.shopping_cart_outlined),
                  SizedBox(height: 4),
                  Text("Keranjang", style: TextStyle(fontSize: 12)),
                ],
              ),
            ),

            Expanded(
              flex: 2,
              child: ElevatedButton(
                onPressed: null,
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.redAccent,
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                  padding: const EdgeInsets.symmetric(vertical: 14),
                ),
                child: const Text(
                  "Checkout",
                  style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold),
                ),
              ),
            ),
          ],
        ),
      ),

      // ==========================
      //  BODY (SCROLL)
      // ==========================
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // ==================================
              // GAMBAR PRODUK + BACK BUTTON
              // ==================================
              Stack(
                children: [
                  Image.asset(
                    "assets/images/calcium_phosphorus.png",
                    width: double.infinity,
                    height: 260,
                    fit: BoxFit.cover,
                  ),

                  Positioned(
                    top: 16,
                    left: 16,
                    child: GestureDetector(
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
                  ),
                ],
              ),

              // ==================================
              // INFORMASI PRODUK
              // ==================================
              Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: const [
                    Text(
                      "Calcium-phosphorus plus vitamin D",
                      style: TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w700,
                        height: 1.4,
                        color: Colors.black87,
                      ),
                    ),
                    SizedBox(height: 8),

                    Text(
                      "Rp. 100.598",
                      style: TextStyle(
                        color: Colors.redAccent,
                        fontWeight: FontWeight.bold,
                        fontSize: 15,
                      ),
                    ),
                    SizedBox(height: 4),

                    Text(
                      "230 Terjual",
                      style: TextStyle(color: Colors.grey, fontSize: 12),
                    ),
                    SizedBox(height: 12),

                    Divider(color: Colors.black26, height: 1),
                    SizedBox(height: 16),

                    // ==================================
                    // DESKRIPSI
                    // ==================================
                    Text(
                      "Deskripsi barang",
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    SizedBox(height: 8),

                    Text(
                      "🐾 Calcium Phosphorus + Vitamin D – Suplemen Tulang & Gigi untuk Hewan Peliharaan 🐾\n\n"
                      "✨ Bantu jaga kesehatan tulang, gigi, dan pertumbuhan optimal anjing/kucing kesayangan Anda dengan Calcium Phosphorus + Vitamin D! "
                      "Kombinasi kalsium, fosfor, dan vitamin D membantu penyerapan nutrisi lebih baik sehingga tulang tetap kuat dan sehat.\n\n"
                      "Manfaat Utama:\n"
                      "✔ Mendukung pertumbuhan tulang & gigi yang kuat\n"
                      "✔ Membantu penyerapan kalsium lebih optimal\n"
                      "✔ Ideal untuk anjing/kucing masa pertumbuhan\n"
                      "✔ Membantu mencegah masalah tulang & sendi\n\n",
                      style: TextStyle(
                        fontSize: 13,
                        height: 1.5,
                        color: Colors.black87,
                      ),
                    ),

                    SizedBox(height: 16),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
