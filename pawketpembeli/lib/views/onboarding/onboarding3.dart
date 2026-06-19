import 'package:flutter/material.dart';

class OnboardingPage3 extends StatelessWidget {
  const OnboardingPage3({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment:
          MainAxisAlignment.center, // 🔹 Pusatkan isi secara vertikal
      children: [
        Expanded(
          flex: 6, // 🔹 Atur proporsi tinggi untuk gambar
          child: Center(
            child: Image.asset('assets/images/onboard3.png', height: 300),
          ),
        ),

        const SizedBox(height: 24),

        Expanded(
          flex: 4, // 🔹 Atur proporsi tinggi untuk teks
          child: Column(
            mainAxisAlignment:
                MainAxisAlignment.center, // 🔹 Pusatkan teks di bagian bawah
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
                    TextSpan(text: 'PRAKTIS, HEMAT, DAN BIKIN\nANABULMU '),
                    TextSpan(
                      text: 'BAHAGIA',
                      style: TextStyle(color: Color(0xFF41D8E9)),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 12),
              const Padding(
                padding: EdgeInsets.symmetric(horizontal: 24.0),
                child: Text(
                  'Praktis, hemat, dan bikin hewan peliharaan bahagia, memberikan pengalaman belanja yang mudah sekaligus menyenangkan untukmu dan anabul.',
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
