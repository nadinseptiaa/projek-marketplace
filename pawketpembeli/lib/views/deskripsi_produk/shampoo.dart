import 'package:flutter/material.dart';
import 'package:pawketpembeli/views/chat/chat1.dart';
import 'package:pawketpembeli/views/keranjang/checkout.dart';
import 'package:pawketpembeli/views/keranjang/keranjang.dart';

class ShampooPage extends StatelessWidget {
  const ShampooPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFFFAF5),

      // =====================================================
      // BOTTOM NAVIGATION (CHAT - KERANJANG - CHECKOUT)
      // =====================================================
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
                children: [
                  IconButton(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => Chat1()),
                      );
                    },
                    icon: Icon(Icons.chat_bubble_outline),
                  ),
                  SizedBox(height: 4),
                  Text("Chat", style: TextStyle(fontSize: 12)),
                ],
              ),
            ),
            Expanded(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  IconButton(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => HalamanKeranjang(),
                        ),
                      );
                    },
                    icon: Icon(Icons.shopping_cart_outlined),
                  ),
                  SizedBox(height: 4),
                  Text("Keranjang", style: TextStyle(fontSize: 12)),
                ],
              ),
            ),
            Expanded(
              flex: 2,
              child: ElevatedButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => CheckoutPage()),
                  );
                },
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

      // =====================================================
      // BODY (SCROLL)
      // =====================================================
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // =====================================================
              // GAMBAR PRODUK + TOMBOL BACK
              // =====================================================
              Stack(
                children: [
                  Image.asset(
                    "assets/images/shampoo.png",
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

              // =====================================================
              // INFORMASI PRODUK
              // =====================================================
              Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: const [
                    Text(
                      "DR FLICK Shampoo Kucing Anjing Shampoo Kutu Jamur..",
                      style: TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w700,
                        height: 1.4,
                        color: Colors.black87,
                      ),
                    ),

                    SizedBox(height: 8),

                    Text(
                      "Rp. 25.000",
                      style: TextStyle(
                        color: Colors.redAccent,
                        fontWeight: FontWeight.bold,
                        fontSize: 15,
                      ),
                    ),

                    SizedBox(height: 4),

                    Text(
                      "5 rb+ Terjual",
                      style: TextStyle(color: Colors.grey, fontSize: 12),
                    ),

                    SizedBox(height: 12),
                    Divider(color: Colors.black26, height: 1),
                    SizedBox(height: 16),

                    // =====================================================
                    // DESKRIPSI PRODUK
                    // =====================================================
                    Text(
                      "Deskripsi barang",
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    SizedBox(height: 10),

                    Text(
                      "🐾 DR FLICK Shampoo Kucing & Anjing – Anti Kutu & Jamur 🐾\n\n"
                      "✨ Jaga kebersihan dan kesehatan bulu hewan kesayangan dengan DR FLICK Shampoo! "
                      "Diformulasikan khusus untuk membantu mengatasi kutu, jamur, serta menjaga bulu tetap sehat, bersih, dan harum.\n\n"
                      "Keunggulan Produk:\n"
                      "✔ Membantu menghilangkan kutu & parasit pada bulu\n"
                      "✔ Efektif melawan jamur penyebab gatal & iritasi kulit\n"
                      "✔ Menjadikan bulu lebih halus, lembut, dan wangi segar\n"
                      "✔ Aman untuk anjing & kucing semua usia\n",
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
