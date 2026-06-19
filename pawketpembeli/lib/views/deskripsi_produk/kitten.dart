import 'package:flutter/material.dart';
import 'package:pawketpembeli/views/chat/chat1.dart';
import 'package:pawketpembeli/views/keranjang/checkout.dart';
import 'package:pawketpembeli/views/keranjang/keranjang.dart';
import 'package:pawketpembeli/views/login/profile_penjual.dart';

class KittenPage extends StatelessWidget {
  const KittenPage({super.key});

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
                    "assets/images/kitten.png",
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
                      "Susu Kucing 20gr Growssy Milk Kitten Cat 20 gram Baby Milk per 1 Sachet",
                      style: TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w700,
                        color: Colors.black87,
                        height: 1.4,
                      ),
                    ),
                    const SizedBox(height: 8),
                    const Text(
                      "Rp. 8.000",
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
                      "Deskripsi Barang",
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.bold,
                        color: Colors.black87,
                      ),
                    ),
                    const SizedBox(height: 8),
                    const Text(
                      "Growssy Cat Milk adalah susu khusus untuk kucing yang diformulasikan dengan nutrisi lengkap, aman untuk pencernaan, "
                      "dan rendah laktosa sehingga tidak menyebabkan diare. Susu ini cocok diberikan untuk anak kucing, kucing dewasa, maupun "
                      "kucing menyusui agar tetap sehat, aktif, dan memiliki bulu yang lembut serta mengkilap. "
                      "Dengan kandungan vitamin dan mineral yang seimbang, Growssy membantu menjaga metabolisme tubuh dan daya tahan kucing.",
                      style: TextStyle(fontSize: 13, height: 1.5),
                    ),
                    const SizedBox(height: 16),

                    // ✨ Keunggulan
                    const Text(
                      "✨ Keunggulan:",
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
                            "• Rendah laktosa, aman untuk pencernaan kucing",
                          ),
                          Text(
                            "• Kaya vitamin, mineral, dan taurine untuk kesehatan mata & jantung",
                          ),
                          Text(
                            "• Membantu pertumbuhan tulang dan gigi anak kucing",
                          ),
                          Text(
                            "• Rasa lezat yang disukai kucing, mudah dilarutkan",
                          ),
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
                                "CatMommy_77",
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
                                Icons.star_half,
                                color: Colors.amber,
                                size: 16,
                              ),
                              SizedBox(width: 6),
                              Text(
                                "anak kucingku jadi lebih sehat & aktif!",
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
