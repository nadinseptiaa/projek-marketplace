import 'package:flutter/material.dart';
import 'package:pawketpembeli/views/chat/profile.dart';

class NilaiKami extends StatefulWidget {
  const NilaiKami({super.key});

  @override
  State<NilaiKami> createState() => _NilaiKami();
}

class _NilaiKami extends State<NilaiKami> {
  bool showThankYou = false;
  int rating = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffF5EFE6),
      body: Stack(
        children: [
          // 🌊 Wave biru atas
          Positioned(
            top: 0,
            left: 0,
            right: 150,
            child: Image.asset(
              "assets/images/wavebiru.png",
              height: 200,
              fit: BoxFit.fitWidth,
            ),
          ),

          // 🌼 Wave kuning bawah
          Positioned(
            bottom: -120,
            left: 0,
            right: 0,
            child: Transform(
              alignment: Alignment.center,
              transform: Matrix4.rotationY(3.1416),
              child: Image.asset(
                "assets/images/wavekuning.png",
                height: 260,
                fit: BoxFit.cover,
              ),
            ),
          ),

          // 🐶🐱 gambar hewan
          Positioned(
            bottom: 0,
            left: 0,
            right: 0,
            child: Image.asset(
              "assets/images/paw.png",
              height: 180,
              fit: BoxFit.contain,
            ),
          ),

          SafeArea(
            child: Column(
              children: [
                const SizedBox(height: 20),

                // 🔙 Tombol back + Judul
                Row(
                  children: [
                    const SizedBox(width: 15),
                    Container(
                      padding: const EdgeInsets.all(7),
                      decoration: BoxDecoration(
                        color: const Color(0xffFFEEAC),
                        shape: BoxShape.circle,
                      ),
                      child: IconButton(
                        onPressed: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(builder: (context) => Profile()),
                          );
                        },
                        icon: Icon(
                          Icons.arrow_back_ios,
                          color: Colors.black,
                          size: 20,
                        ),
                      ),
                    ),
                    const SizedBox(width: 15),
                    Text(
                      "Nilai Kami",
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 100),

                // 🌟 Popup Rating
                if (!showThankYou) buildRatingPopup(),

                // 🌟 Popup Terima Kasih
                if (showThankYou) buildThankYouPopup(),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // ⭐ POPUP PERTAMA (beri nilai)
  Widget buildRatingPopup() {
    return Center(
      child: Container(
        padding: const EdgeInsets.only(top: 45, bottom: 20),
        width: 290,
        decoration: BoxDecoration(
          color: const Color(0xffFFF5C4),
          borderRadius: BorderRadius.circular(18),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.15),
              blurRadius: 6,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Stack(
          clipBehavior: Clip.none,
          children: [
            // 🐾 Circle Paw
            Positioned(
              top: -40,
              left: 0,
              right: 0,
              child: CircleAvatar(
                radius: 32,
                backgroundColor: const Color(0xffA8DADC),
                child: Image.asset("assets/images/paw.png", width: 35),
              ),
            ),

            Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                // ❌ Close
                Align(
                  alignment: Alignment.topRight,
                  child: GestureDetector(
                    onTap: () => Navigator.pop(context),
                    child: const Padding(
                      padding: EdgeInsets.only(right: 10),
                      child: Icon(Icons.close, size: 18),
                    ),
                  ),
                ),

                Padding(
                  padding: const EdgeInsets.only(top: 10),
                  child: Text(
                    "Suka PawKet?\nBeri Penilaian untuk Kami!",
                    textAlign: TextAlign.center,
                    style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600),
                  ),
                ),

                const SizedBox(height: 12),

                // ❤️ Heart rating
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: List.generate(5, (i) {
                    return GestureDetector(
                      onTap: () {
                        setState(() => rating = i + 1);
                      },
                      child: Padding(
                        padding: const EdgeInsets.all(4),
                        child: Icon(
                          Icons.favorite,
                          size: 28,
                          color: i < rating ? Colors.red : Colors.grey.shade300,
                        ),
                      ),
                    );
                  }),
                ),

                const SizedBox(height: 15),

                // 🔘 Tombol Kirim
                GestureDetector(
                  onTap: () {
                    if (rating > 0) {
                      setState(() => showThankYou = true);
                    }
                  },
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      vertical: 10,
                      horizontal: 25,
                    ),
                    decoration: BoxDecoration(
                      color: const Color(0xffA8DADC),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Text(
                      "KIRIM",
                      style: TextStyle(
                        color: Colors.black87,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  // 🎉 POPUP TERIMA KASIH
  Widget buildThankYouPopup() {
    return Center(
      child: Container(
        padding: const EdgeInsets.only(top: 45, bottom: 25),
        width: 290,
        decoration: BoxDecoration(
          color: const Color(0xffFFF5C4),
          borderRadius: BorderRadius.circular(18),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.15),
              blurRadius: 6,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Stack(
          clipBehavior: Clip.none,
          children: [
            // 🐾 Paw Icon
            Positioned(
              top: -40,
              left: 0,
              right: 0,
              child: CircleAvatar(
                radius: 32,
                backgroundColor: const Color(0xffA8DADC),
                child: Image.asset("assets/images/paw.png", width: 35),
              ),
            ),

            Center(
              child: Column(
                children: [
                  Padding(
                    padding: const EdgeInsets.only(top: 35),
                    child: Text(
                      "Terima Kasih Atas Penilaiannya!",
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),

                  const SizedBox(height: 20, width: 50),

                  // 🔘 Kembali
                  GestureDetector(
                    onTap: () => Navigator.pop(context),
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        vertical: 10,
                        horizontal: 25,
                      ),
                      decoration: BoxDecoration(
                        color: const Color(0xffA8DADC),
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Text(
                        "Kembali",
                        style: TextStyle(
                          color: Colors.black87,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
