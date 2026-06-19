import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class SedangDikirim extends StatelessWidget {
  const SedangDikirim({super.key});

  @override
  Widget build(BuildContext context) {
    // Hilangkan status bar agar tampil penuh
    SystemChrome.setEnabledSystemUIMode(SystemUiMode.manual, overlays: []);

    return Scaffold(
      backgroundColor: const Color(0xffF5EFE6), // warna latar utama
      body: Stack(
        children: [
          // 🌊 Wave biru atas (remang lembut)
          Positioned(
            top: 0,
            left: 0,
            right: 170,
            child: Opacity(
              opacity: 0.45, // efek remang
              child: Image.asset(
                'assets/images/wavebiru.png',
                fit: BoxFit.fitWidth,
                height: 180,
              ),
            ),
          ),

          // 🩵 Konten utama
          SafeArea(
            child: SingleChildScrollView(
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 25.0,
                  vertical: 20.0,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // 🔹 HEADER
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.symmetric(
                        horizontal: 15,
                        vertical: 14,
                      ),
                      decoration: BoxDecoration(
                        color: const Color(0xffFFF9F4),
                        borderRadius: BorderRadius.circular(15),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.15),
                            blurRadius: 6,
                            offset: const Offset(0, 3),
                          ),
                        ],
                      ),
                      child: Row(
                        children: [
                          GestureDetector(
                            onTap: () => Navigator.pop(context),
                            child: Container(
                              decoration: const BoxDecoration(
                                color: Color(0xffFDF3CC),
                                shape: BoxShape.circle,
                              ),
                              padding: const EdgeInsets.all(8),
                              child: const Icon(
                                Icons.arrow_back_ios,
                                color: Colors.black,
                                size: 20,
                              ),
                            ),
                          ),
                          const SizedBox(width: 12),
                          Text(
                            "Sedang Dikirim",
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 18,
                              color: Colors.black,
                            ),
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 25),

                    // 🔸 ESTIMASI PENGIRIMAN
                    Text(
                      "Estimasi tiba : 10 Sep - 12 Sep",
                      style: TextStyle(
                        color: const Color(0xff0987A9),
                        fontWeight: FontWeight.w600,
                        fontSize: 15,
                      ),
                    ),
                    const SizedBox(height: 6),

                    // 🔸 INFO EKSPEDISI + RINCIAN PESANAN
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Expanded(
                          child: Text(
                            "JNE Express\n6678222400093326",
                            style: TextStyle(
                              color: Colors.black87,
                              fontSize: 13,
                              height: 1.4,
                            ),
                          ),
                        ),
                        Container(
                          decoration: BoxDecoration(
                            color: const Color(0xffE8F8F6),
                            borderRadius: BorderRadius.circular(8),
                            border: Border.all(color: Colors.black26),
                          ),
                          padding: const EdgeInsets.symmetric(
                            horizontal: 10,
                            vertical: 4,
                          ),
                          child: Text(
                            "Rincian Pesanan",
                            style: TextStyle(
                              fontSize: 12,
                              color: Colors.black87,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 8),
                    Container(height: 1, color: Colors.black.withOpacity(0.6)),

                    const SizedBox(height: 25),

                    // 🔹 STATUS PENGIRIMAN DENGAN GARIS-GARIS
                    Container(
                      margin: const EdgeInsets.only(left: 10, right: 10),
                      child: Stack(
                        children: [
                          // Garis vertikal tipis
                          Positioned(
                            left: 4.5,
                            top: 8,
                            bottom: 0,
                            child: Container(
                              width: 1,
                              color: Colors.black.withOpacity(0.2),
                            ),
                          ),
                          // Isi timeline
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              _buildTimelineItem(
                                "Pesanan telah diserahkan ke jasa kirim untuk diproses.",
                                "5 September 2025",
                                true,
                              ),
                              _buildTimelineItem(
                                "Pengirim telah mengatur pengiriman. Menunggu pesanan diserahkan ke pihak jasa kirim.",
                                "4 September 2025",
                                true,
                              ),
                              _buildTimelineItem(
                                "Pesanan Dibuat",
                                "4 September 2025",
                                false,
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 25),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  // 🔹 Widget timeline status pengiriman
  Widget _buildTimelineItem(String text, String date, bool isActive) {
    return Container(
      margin: const EdgeInsets.only(bottom: 25),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Titik bulat timeline
          Container(
            margin: const EdgeInsets.only(top: 4),
            width: 10,
            height: 10,
            decoration: BoxDecoration(
              color: isActive ? const Color(0xff0987A9) : Colors.grey.shade400,
              shape: BoxShape.circle,
            ),
          ),
          const SizedBox(width: 10),
          // Teks deskripsi
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  text,
                  style: TextStyle(
                    fontSize: 13,
                    color: Colors.black87,
                    height: 1.4,
                  ),
                ),
                const SizedBox(height: 3),
                Text(
                  date,
                  style: TextStyle(fontSize: 12, color: Colors.grey.shade700),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
