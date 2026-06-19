import 'package:flutter/material.dart';
import 'alamat3.dart';

class KecamatanPage extends StatelessWidget {
  final String provinsi;
  final String kota;

  const KecamatanPage({super.key, required this.provinsi, required this.kota});

  @override
  Widget build(BuildContext context) {
    final List<String> kecamatanList = [
      "BANDA SAKTI",
      "BLANG MANGAT",
      "MUARA DUA",
      "MUARA SATU",
    ];

    return Scaffold(
      backgroundColor: const Color(0xFFF8F3E8),
      body: Stack(
        children: [
          // Background wave biru atas
          Positioned(
            top: 0,
            left: 0,
            right: 0,
            child: Image.asset(
              'assets/images/wavebiru.png',
              fit: BoxFit.fitWidth,
              height: 250,
            ),
          ),

          // Background wave kuning bawah
          Positioned(
            bottom: 0,
            right: 0,
            child: Image.asset(
              'assets/images/wavekuning.png',
              fit: BoxFit.fitWidth,
              width: MediaQuery.of(context).size.width * 0.9,
            ),
          ),

          // Konten utama
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Header
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.symmetric(
                      vertical: 14,
                      horizontal: 16,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(16),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.1),
                          blurRadius: 6,
                          offset: const Offset(0, 3),
                        ),
                      ],
                    ),
                    child: Text(
                      "Kecamatan – $kota",
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 18,
                      ),
                    ),
                  ),

                  const SizedBox(height: 40),

                  // List Kecamatan
                  ...kecamatanList.map(
                    (nama) => GestureDetector(
                      onTap: () {
                        // Pindah ke Kode Pos
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => KodePosPage(
                              provinsi: provinsi,
                              kota: kota,
                              kecamatan: nama,
                            ),
                          ),
                        );
                      },
                      child: Padding(
                        padding: const EdgeInsets.only(bottom: 12),
                        child: Container(
                          width: double.infinity,
                          padding: const EdgeInsets.symmetric(
                            horizontal: 15,
                            vertical: 10,
                          ),
                          decoration: BoxDecoration(
                            color: const Color(0xFFD8F1F1),
                            borderRadius: BorderRadius.circular(10),
                            boxShadow: const [
                              BoxShadow(
                                color: Colors.black26,
                                offset: Offset(2, 2),
                                blurRadius: 4,
                              ),
                            ],
                          ),
                          child: Text(
                            nama,
                            style: const TextStyle(
                              fontWeight: FontWeight.w600,
                              fontSize: 13,
                              letterSpacing: 0.5,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
