import 'package:flutter/material.dart';

class MetodePembayaranPage extends StatelessWidget {
  const MetodePembayaranPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffF8F1E7), // background krem lembut
      body: Stack(
        children: [
          // 🔷 Background lengkung atas
          Positioned(
            top: 0,
            left: 0,
            child: Container(
              width: 260,
              height: 210,
              decoration: const BoxDecoration(
                color: Color(0xffA6D9D2),
                borderRadius: BorderRadius.only(
                  bottomRight: Radius.circular(140),
                ),
              ),
            ),
          ),

          // 🟡 Background lengkung bawah
          Positioned(
            bottom: 0,
            right: 0,
            child: Container(
              width: 260,
              height: 210,
              decoration: const BoxDecoration(
                color: Color(0xffFDECB4),
                borderRadius: BorderRadius.only(topLeft: Radius.circular(140)),
              ),
            ),
          ),

          // 📦 Isi Halaman
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // ===============================
                  // 🔘 Custom Appbar
                  // ===============================
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 15,
                      vertical: 14,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(25),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.07),
                          blurRadius: 7,
                          offset: const Offset(0, 2),
                        ),
                      ],
                    ),
                    child: Row(
                      children: [
                        GestureDetector(
                          onTap: () => Navigator.pop(context),
                          child: Container(
                            padding: const EdgeInsets.all(6),
                            decoration: BoxDecoration(
                              color: const Color(0xffEFEFEF),
                              borderRadius: BorderRadius.circular(30),
                            ),
                            child: const Icon(Icons.arrow_back, size: 20),
                          ),
                        ),
                        const SizedBox(width: 15),
                        const Text(
                          "Metode Pembayaran",
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 25),

                  const Text(
                    "Pilih Metode Pembayaran",
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                      color: Colors.black87,
                    ),
                  ),

                  const SizedBox(height: 20),

                  // ===============================
                  // 🔵 CARD BSI
                  // ===============================
                  _paymentCard(
                    image: "assets/images/bsi.png",
                    title: "BANK SYARIAH INDONESIA",
                    onTap: () {},
                  ),

                  const SizedBox(height: 12),

                  // ===============================
                  // 🔳 CARD QRIS
                  // ===============================
                  _paymentCard(
                    image: "assets/images/qris.png",
                    title: "QRIS",
                    onTap: () {},
                  ),

                  const SizedBox(height: 12),

                  // ===============================
                  // 🟠 CARD COD
                  // ===============================
                  _paymentCard(
                    image: "assets/images/cod.png",
                    title: "Cash On Delivery",
                    onTap: () {},
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  // 🔧 COMPONENT REUSABLE
  Widget _paymentCard({
    required String image,
    required String title,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 14),
        decoration: BoxDecoration(
          color: const Color(0xffE6E6E6),
          borderRadius: BorderRadius.circular(14),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.06),
              blurRadius: 6,
              offset: const Offset(0, 3),
            ),
          ],
        ),
        child: Row(
          children: [
            Image.asset(image, height: 45),
            const SizedBox(width: 15),
            Expanded(
              child: Text(
                title,
                style: const TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
