import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class SedangDikirim extends StatelessWidget {
  const SedangDikirim({super.key});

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
            right: 170,
            child: Opacity(
              opacity: 0.45,
              child: Image.asset(
                'assets/images/wavebiru.png',
                fit: BoxFit.fitWidth,
                height: 180,
              ),
            ),
          ),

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
                    // HEADER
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
                          const Text(
                            "Sedang Dikirim",
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 18,
                            ),
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 25),

                    // ESTIMASI
                    const Text(
                      "Estimasi tiba : 10 Sep - 12 Sep",
                      style: TextStyle(
                        color: Color(0xff0987A9),
                        fontWeight: FontWeight.w600,
                        fontSize: 15,
                      ),
                    ),
                    const SizedBox(height: 6),

                    // INFO EKSPEDISI (SUDAH TANPA TOMBOL)
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: const [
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
                      ],
                    ),

                    const SizedBox(height: 8),
                    Container(height: 1, color: Colors.black54),

                    const SizedBox(height: 25),

                    // TIMELINE
                    Container(
                      margin: const EdgeInsets.symmetric(horizontal: 10),
                      child: Stack(
                        children: [
                          Positioned(
                            left: 4.5,
                            top: 8,
                            bottom: 0,
                            child: Container(width: 1, color: Colors.black26),
                          ),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              _buildTimelineItem(
                                "Pesanan telah diserahkan ke jasa kirim untuk diproses.",
                                "5 September 2025",
                                true,
                              ),
                              _buildTimelineItem(
                                "Pengirim telah mengatur pengiriman.",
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

  Widget _buildTimelineItem(String text, String date, bool isActive) {
    return Container(
      margin: const EdgeInsets.only(bottom: 25),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            margin: const EdgeInsets.only(top: 4),
            width: 10,
            height: 10,
            decoration: BoxDecoration(
              color: isActive ? const Color(0xff0987A9) : Colors.grey,
              shape: BoxShape.circle,
            ),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(text, style: const TextStyle(fontSize: 13)),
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
