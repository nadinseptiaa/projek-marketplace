import 'package:flutter/material.dart';

class OnboardingPage1 extends StatelessWidget {
  const OnboardingPage1({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment:
          MainAxisAlignment.center, // atur semua isi ke tengah vertikal
      children: [
        // Gambar di tengah
        Image.asset('assets/images/onboard2.png', height: 300),

        const SizedBox(height: 24),

        // Judul utama dengan teks berwarna
        RichText(
          textAlign: TextAlign.center,
          text: const TextSpan(
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: Colors.black87,
            ),
            children: [
              TextSpan(text: 'GRATIS ONGKIR, '),
              TextSpan(
                text: 'CEPAT ',
                style: TextStyle(color: Color(0xFF41D8E9)),
              ),
              TextSpan(text: 'SAMPAI KE RUMAH'),
            ],
          ),
        ),

        const SizedBox(height: 12),

        // Deskripsi
        const Padding(
          padding: EdgeInsets.symmetric(horizontal: 24),
          child: Text(
            'Gratis ongkir, cepat sampai ke rumah, membuat belanja jadi lebih hemat, '
            'praktis, dan pastinya bikin hewan kesayanganmu senang.',
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 14, color: Colors.black54, height: 1.5),
          ),
        ),
      ],
    );
  }
}
