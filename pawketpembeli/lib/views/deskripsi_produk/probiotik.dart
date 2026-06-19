import 'package:flutter/material.dart';
import 'package:pawketpembeli/views/chat/chat1.dart';
import 'package:pawketpembeli/views/keranjang/checkout.dart';
import 'package:pawketpembeli/views/keranjang/keranjang.dart';
import 'package:pawketpembeli/views/login/profile_penjual.dart';

class ProbiotikPage extends StatelessWidget {
  const ProbiotikPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFFFAF5),

      // ✅ Tombol bawah (Chat - Keranjang - Checkout)
      bottomNavigationBar: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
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
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 15),
                ),
              ),
            ),
          ],
        ),
      ),

      // ✅ Konten scrollable
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.only(bottom: 30),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // 🖼️ Gambar produk + tombol back
              Stack(
                children: [
                  Image.asset(
                    "assets/images/probiotik.png",
                    width: double.infinity,
                    height: 250,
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

              // 📝 Informasi Produk
              Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      "Pethonesty Digestivew Probiotik+ For Cat + Immune",
                      style: TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w700,
                        color: Colors.black87,
                        height: 1.4,
                      ),
                    ),
                    const SizedBox(height: 8),
                    const Text(
                      "Rp. 43.598",
                      style: TextStyle(
                        color: Colors.redAccent,
                        fontWeight: FontWeight.bold,
                        fontSize: 15,
                      ),
                    ),
                    const SizedBox(height: 4),
                    const Text(
                      "230 Terjual",
                      style: TextStyle(fontSize: 12, color: Colors.grey),
                    ),
                    const SizedBox(height: 12),
                    const Divider(thickness: 1, color: Colors.black12),
                    const SizedBox(height: 16),

                    // 📄 Deskripsi Barang
                    const Text(
                      "Deskripsi barang",
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.bold,
                        color: Colors.black87,
                      ),
                    ),
                    const SizedBox(height: 8),
                    const Text(
                      "🐱 Pethonesty Digestive Probiotic+ For Cat + Immune adalah suplemen pencernaan dan peningkat imun khusus untuk kucing. "
                      "Diformulasikan dari bahan alami pilihan yang mendukung kesehatan usus dan meningkatkan daya tahan tubuh. "
                      "Kandungan probiotik aktifnya membantu menjaga keseimbangan bakteri baik di saluran pencernaan, "
                      "serta menurunkan risiko gangguan pencernaan seperti muntah, diare, dan sembelit. Produk ini cocok digunakan setiap hari "
                      "sebagai pendukung nutrisi tambahan untuk menjaga vitalitas dan keceriaan si manis.",
                      style: TextStyle(fontSize: 13, height: 1.5),
                    ),
                    const SizedBox(height: 16),

                    // ✨ Manfaat Utama
                    const Text(
                      "✨ Manfaat Utama:",
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 13,
                      ),
                    ),
                    const SizedBox(height: 8),
                    const Padding(
                      padding: EdgeInsets.only(left: 10),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            "✔ Membantu menjaga keseimbangan flora usus kucing",
                          ),
                          Text(
                            "✔ Meningkatkan daya tahan tubuh & kekebalan alami",
                          ),
                          Text(
                            "✔ Mengurangi masalah pencernaan seperti diare atau muntah",
                          ),
                          Text("✔ Membantu penyerapan nutrisi lebih baik"),
                          Text("✔ Menjaga nafsu makan dan berat badan ideal"),
                        ],
                      ),
                    ),
                    const SizedBox(height: 16),

                    // 📦 Komposisi
                    const Text(
                      "🧾 Komposisi Utama:",
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 13,
                      ),
                    ),
                    const SizedBox(height: 8),
                    const Padding(
                      padding: EdgeInsets.only(left: 10),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            "• Probiotik aktif Lactobacillus acidophilus & Enterococcus faecium",
                          ),
                          Text("• Vitamin E & C untuk memperkuat sistem imun"),
                          Text("• Prebiotik alami dari ekstrak inulin & ragi"),
                          Text("• Perisa ayam alami agar disukai kucing"),
                          Text("• Tanpa pewarna dan pengawet buatan"),
                        ],
                      ),
                    ),
                    const SizedBox(height: 20),

                    // 🏪 Informasi Toko
                    Container(
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(color: Colors.black12),
                      ),
                      child: Row(
                        children: [
                          const CircleAvatar(
                            backgroundColor: Colors.brown,
                            radius: 22,
                            child: Icon(Icons.store, color: Colors.white),
                          ),
                          const SizedBox(width: 10),
                          const Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  "Luckypetshop",
                                  style: TextStyle(
                                    fontWeight: FontWeight.bold,
                                    fontSize: 13,
                                  ),
                                ),
                                Row(
                                  children: [
                                    Icon(
                                      Icons.location_on,
                                      size: 14,
                                      color: Colors.grey,
                                    ),
                                    SizedBox(width: 4),
                                    Text(
                                      "Bandung",
                                      style: TextStyle(
                                        fontSize: 12,
                                        color: Colors.grey,
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                          ElevatedButton(
                            onPressed: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => ProfilPenjualPage(),
                                ),
                              );
                            },
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Color(0xFFBFE6E1),
                              foregroundColor: Colors.brown,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(8),
                              ),
                            ),
                            child: const Text("Kunjungi Toko"),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 20),

                    // ⭐ Ulasan Produk
                    const Text(
                      "Ulasan",
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 14,
                      ),
                    ),
                    const SizedBox(height: 10),
                    Container(
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(color: Colors.black12),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: const [
                              Icon(
                                Icons.account_circle,
                                color: Colors.black54,
                                size: 32,
                              ),
                              SizedBox(width: 8),
                              Text(
                                "MeowLover88",
                                style: TextStyle(fontWeight: FontWeight.bold),
                              ),
                            ],
                          ),
                          const SizedBox(height: 4),
                          Row(
                            children: const [
                              Icon(Icons.star, color: Colors.amber, size: 16),
                              Icon(Icons.star, color: Colors.amber, size: 16),
                              Icon(Icons.star, color: Colors.amber, size: 16),
                              Icon(Icons.star, color: Colors.amber, size: 16),
                              Icon(
                                Icons.star_border,
                                color: Colors.amber,
                                size: 16,
                              ),
                              SizedBox(width: 6),
                              Text(
                                "kucingku jadi lebih aktif & jarang sakit!",
                                style: TextStyle(fontSize: 12),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 40),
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
