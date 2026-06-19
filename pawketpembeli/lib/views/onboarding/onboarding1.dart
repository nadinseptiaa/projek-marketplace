import 'package:flutter/material.dart';

class OnboardingPage2 extends StatelessWidget {
  const OnboardingPage2({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment:
          MainAxisAlignment.center, // 🔹 Pusatkan isi secara vertikal
      children: [
        Expanded(
          flex: 6, // 🔹 proporsi ruang gambar
          child: Center(
            child: Image.asset('assets/images/onboard1.png', height: 400),
          ),
        ),
        const SizedBox(height: 24),
        Expanded(
          flex: 4, // 🔹 proporsi ruang teks
          child: Column(
            mainAxisAlignment:
                MainAxisAlignment.center, // 🔹 pusatkan teks di bagian bawah
            children: [
              RichText(
                textAlign: TextAlign.center,
                text: const TextSpan(
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: Colors.black87,
                  ),
                  children: [
                    TextSpan(text: 'CARI KEBUTUHAN '),
                    TextSpan(
                      text: 'ANABULMU ',
                      style: TextStyle(color: Color(0xFF41D8E9)),
                    ),
                    TextSpan(text: 'DENGAN MUDAH'),
                  ],
                ),
              ),
              const SizedBox(height: 12),
              const Padding(
                padding: EdgeInsets.symmetric(horizontal: 24.0),
                child: Text(
                  'Bergabung dengan kami dan temukan kebutuhan hewan peliharaan terbaik di PawKet.',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 14,
                    color: Colors.black54,
                    height: 1.5,
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
