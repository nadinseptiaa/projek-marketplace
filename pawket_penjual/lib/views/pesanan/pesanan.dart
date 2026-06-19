import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_application_1/views/login/dashboard.dart';

class Pesanan extends StatefulWidget {
  const Pesanan({super.key});

  @override
  State<Pesanan> createState() => _PesananState();
}

class _PesananState extends State<Pesanan> {
  int selectedIndex = 0; // 0: Diproses, 1: Dikirim, 2: Selesai

  @override
  Widget build(BuildContext context) {
    // Hilangkan status bar agar tampil full
    SystemChrome.setEnabledSystemUIMode(SystemUiMode.manual, overlays: []);

    return Scaffold(
      backgroundColor: const Color(0xffF5EFE6),
      body: Stack(
        children: [
          // 🌊 Background wave atas (tanpa efek remang)
          Positioned(
            top: 0,
            left: 0,
            right: 160,
            child: Image.asset(
              'assets/images/wavebiru.png',
              fit: BoxFit.fitWidth,
              height: 200,
            ),
          ),

          // 🌸 Konten utama
          SafeArea(
            child: Column(
              children: [
                const SizedBox(height: 15),

                // 🔹 Header
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.all(8),
                        child: IconButton(
                          onPressed: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => SellerDashboard(),
                              ),
                            );
                          },
                          icon: Icon(Icons.arrow_back_ios),
                        ),
                      ),
                      const SizedBox(width: 15),
                      Text(
                        "Pesanan",
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 20,
                          color: Colors.black,
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 20),

                // 🔘 Tab status pesanan
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    _buildStatusButton("Diproses", 0),
                    _buildStatusButton("Dikirim", 1),
                    _buildStatusButton("Selesai", 2),
                  ],
                ),

                // 🟩 Garis hitam tipis di bawah tab
                Container(
                  margin: const EdgeInsets.only(top: 8),
                  height: 1,
                  color: Colors.black54,
                  width: double.infinity,
                ),

                const SizedBox(height: 20),

                // 🧾 Daftar Pesanan
                Expanded(
                  child: ListView(
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    children: [_buildPesananCard(selectedIndex)],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // 🔘 Tombol Status
  Widget _buildStatusButton(String title, int index) {
    bool isActive = selectedIndex == index;
    return GestureDetector(
      onTap: () {
        setState(() => selectedIndex = index);
      },
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
        decoration: BoxDecoration(
          color: isActive ? const Color(0xffFFEEAC) : Colors.grey.shade300,
          borderRadius: BorderRadius.circular(20),
        ),
        child: Text(
          title,
          style: TextStyle(
            fontSize: 13,
            fontWeight: FontWeight.w600,
            color: Colors.black,
          ),
        ),
      ),
    );
  }

  // 📦 Card Pesanan
  Widget _buildPesananCard(int index) {
    List<Map<String, dynamic>> buttons = [
      {"left": "Detail Pesanan", "right": null},
      {"left": "Lacak", "right": "Pesanan Diterima"},
      {"left": "Beri Penilaian", "right": "Beli lagi"},
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // 🟩 Card Produk
        Container(
          margin: const EdgeInsets.only(bottom: 10),
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: const Color(0xffE7F8F8),
            borderRadius: BorderRadius.circular(12),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.05),
                blurRadius: 3,
                offset: const Offset(0, 2),
              ),
            ],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // 🏪 Nama Toko
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    "Luckypetshop",
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
                  ),
                  const Icon(Icons.arrow_forward_ios, size: 14),
                ],
              ),
              const SizedBox(height: 10),

              // 🐾 Produk
              _buildProductItem(
                "assets/images/kitten.png",
                "Susu Kucing 20gr Growssy Milk Kitten Cat 20 gram Baby Milk per 1 Sachet",
                "Rp. 5.000",
              ),
              const SizedBox(height: 10),
              _buildProductItem(
                "assets/images/tempat_makan.png",
                "Mangkok Keramik Anabul Makan Minum Anjing Kucing Ceramic Bowl",
                "Rp. 43.598",
              ),
            ],
          ),
        ),

        // 🟦 Estimasi tanpa background card
        Container(
          margin: const EdgeInsets.only(top: 10, bottom: 15),
          width: double.infinity,
          decoration: BoxDecoration(
            color: const Color(0xffA8DADC),
            borderRadius: BorderRadius.circular(10),
          ),
          padding: const EdgeInsets.symmetric(vertical: 10),
          alignment: Alignment.center,
          child: Text(
            "Estimasi tiba : 25 Sep - 27 Sep",
            style: TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w500,
              color: Colors.black,
            ),
          ),
        ),

        // 🟨 Tombol bawah tanpa background card
        Row(
          mainAxisAlignment: buttons[index]["right"] != null
              ? MainAxisAlignment.spaceBetween
              : MainAxisAlignment.center,
          children: [
            _buildActionButton(buttons[index]["left"]),
            if (buttons[index]["right"] != null)
              _buildActionButton(buttons[index]["right"]),
          ],
        ),
        const SizedBox(height: 25),
      ],
    );
  }

  // 🧺 Item Produk
  Widget _buildProductItem(String image, String name, String price) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: Colors.black12),
      ),
      padding: const EdgeInsets.all(8),
      child: Row(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(8),
            child: Container(
              color: Colors.grey.shade200,
              width: 60,
              height: 60,
              child: Image.asset(image, fit: BoxFit.cover),
            ),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              name,
              style: TextStyle(fontSize: 12, color: Colors.black87),
              maxLines: 3,
              overflow: TextOverflow.ellipsis,
            ),
          ),
          const SizedBox(width: 10),
          Text(
            price,
            style: TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.bold,
              color: Colors.red,
            ),
          ),
        ],
      ),
    );
  }

  // 🔘 Tombol Aksi Bawah
  Widget _buildActionButton(String? text) {
    return Container(
      margin: const EdgeInsets.only(top: 5),
      padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 6),
      decoration: BoxDecoration(
        color: const Color.fromARGB(255, 225, 224, 224),
        borderRadius: BorderRadius.circular(15),
        border: Border.all(color: Colors.black26),
      ),
      child: Text(
        text ?? "",
        style: TextStyle(fontSize: 12, color: Colors.black87),
      ),
    );
  }
}
