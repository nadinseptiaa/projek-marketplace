import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:pawketpembeli/views/chat/penilaian.dart';
import 'package:pawketpembeli/views/chat/profile.dart';
import 'package:pawketpembeli/views/chat/detailpesanan.dart';
import 'package:pawketpembeli/views/chat/sedangdikirim.dart'; // ✅ TAMBAHAN

class Pesanan extends StatefulWidget {
  const Pesanan({super.key});

  @override
  State<Pesanan> createState() => _PesananState();
}

class _PesananState extends State<Pesanan> {
  int selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    SystemChrome.setEnabledSystemUIMode(SystemUiMode.manual, overlays: []);

    return Scaffold(
      backgroundColor: const Color(0xffF5EFE6),
      body: Stack(
        children: [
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
          SafeArea(
            child: Column(
              children: [
                const SizedBox(height: 15),

                // HEADER
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: Row(
                    children: [
                      IconButton(
                        onPressed: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => const Profile(),
                            ),
                          );
                        },
                        icon: const Icon(Icons.arrow_back_ios, size: 20),
                      ),
                      const SizedBox(width: 15),
                      const Text(
                        "Pesanan",
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 20,
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 20),

                // TAB STATUS
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    _buildStatusButton("Diproses", 0),
                    _buildStatusButton("Dikirim", 1),
                    _buildStatusButton("Selesai", 2),
                  ],
                ),

                Container(
                  margin: const EdgeInsets.only(top: 8),
                  height: 1,
                  color: Colors.black54,
                  width: double.infinity,
                ),

                const SizedBox(height: 20),

                Expanded(
                  child: ListView(
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    children: [_buildPesananCard()],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // TAB BUTTON
  Widget _buildStatusButton(String title, int index) {
    bool isActive = selectedIndex == index;

    return GestureDetector(
      onTap: () {
        setState(() {
          selectedIndex = index;
        });
      },
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
        decoration: BoxDecoration(
          color: isActive ? const Color(0xffFFEEAC) : Colors.grey.shade300,
          borderRadius: BorderRadius.circular(20),
        ),
        child: Text(
          title,
          style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w600),
        ),
      ),
    );
  }

  // CARD PESANAN
  Widget _buildPesananCard() {
    Widget leftButton;
    Widget? rightButton;

    if (selectedIndex == 0) {
      // DIPROSES
      leftButton = _buildActionButton("Detail Pesanan", () {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => const DetailPesanan()),
        );
      });
    } else if (selectedIndex == 1) {
      // DIKIRIM
      leftButton = _buildActionButton("Lacak", () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => const SedangDikirim(), // ✅ MASUK KE SINI
          ),
        );
      });

      rightButton = _buildActionButton("Pesanan Diterima", () {
        print("Pesanan diterima");
      });
    } else {
      // SELESAI
      leftButton = _buildActionButton("Beri Penilaian", () {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => Penilaian()),
        );
      });

      rightButton = _buildActionButton("Beli Lagi", () {
        print("Beli lagi");
      });
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          margin: const EdgeInsets.only(bottom: 10),
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: const Color(0xffE7F8F8),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Column(
            children: [
              const Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    "Luckypetshop",
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
                  ),
                  Icon(Icons.arrow_forward_ios, size: 14),
                ],
              ),
              const SizedBox(height: 10),

              _buildProductItem(
                "assets/images/kitten.png",
                "Susu Kucing 20gr Growssy Milk Kitten Cat",
                "Rp. 5.000",
              ),

              const SizedBox(height: 10),

              _buildProductItem(
                "assets/images/keranjang2.png",
                "Mangkok Keramik Anabul",
                "Rp. 43.598",
              ),
            ],
          ),
        ),

        Container(
          margin: const EdgeInsets.only(top: 10, bottom: 15),
          width: double.infinity,
          decoration: BoxDecoration(
            color: const Color(0xffA8DADC),
            borderRadius: BorderRadius.circular(10),
          ),
          padding: const EdgeInsets.symmetric(vertical: 10),
          alignment: Alignment.center,
          child: const Text(
            "Estimasi tiba : 25 Sep - 27 Sep",
            style: TextStyle(fontSize: 13),
          ),
        ),

        Row(
          mainAxisAlignment: rightButton != null
              ? MainAxisAlignment.spaceBetween
              : MainAxisAlignment.center,
          children: [leftButton, if (rightButton != null) rightButton],
        ),

        const SizedBox(height: 25),
      ],
    );
  }

  // ITEM PRODUK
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
              maxLines: 3,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(fontSize: 12),
            ),
          ),
          const SizedBox(width: 10),
          Text(
            price,
            style: const TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.bold,
              color: Colors.red,
            ),
          ),
        ],
      ),
    );
  }

  // BUTTON
  Widget _buildActionButton(String text, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.only(top: 5),
        padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 6),
        decoration: BoxDecoration(
          color: const Color.fromARGB(255, 225, 224, 224),
          borderRadius: BorderRadius.circular(15),
          border: Border.all(color: Colors.black26),
        ),
        child: Text(text, style: const TextStyle(fontSize: 12)),
      ),
    );
  }
}
