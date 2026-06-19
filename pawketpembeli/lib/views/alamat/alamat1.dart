import 'package:flutter/material.dart';
import 'alamat2.dart';

class KotaPage extends StatelessWidget {
  final String provinsiDipilih; // menerima data dari ProvinsiPage

  const KotaPage({super.key, required this.provinsiDipilih});

  @override
  Widget build(BuildContext context) {
    final List<String> kotaList = [
      "Kab. Aceh Barat",
      "Kab. Aceh Barat Daya",
      "Kab. Aceh Besar",
      "Kab. Aceh Jaya",
      "Kab. Aceh Selatan",
      "Kab. Aceh Singkel",
      "Kab. Aceh Tamiang",
      "Kab. Aceh Tengah",
      "Kab. Aceh Tenggara",
      "Kab. Aceh Timur",
      "Kab. Aceh Utara",
      "Kab. Bener Meriah",
      "Kab. Bireuen",
      "Kab. Gayo Lues",
      "Kab. Nagan Raya",
      "Kab. Pidie",
      "Kab. Pidie Jaya",
      "Kab. Simeulue",
      "Kota Banda Aceh",
      "Kota Langsa",
      "Kota Lhokseumawe",
      "Kota Sabang",
      "Kota Subulussalam",
    ];

    return Scaffold(
      backgroundColor: const Color(0xFFF8F3E8),
      body: Stack(
        children: [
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
          Positioned(
            bottom: 0,
            right: 0,
            child: Image.asset(
              'assets/images/wavekuning.png',
              fit: BoxFit.fitWidth,
              width: MediaQuery.of(context).size.width * 0.9,
            ),
          ),

          SafeArea(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // HEADER
                  Container(
                    padding: const EdgeInsets.symmetric(vertical: 10),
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
                    child: Row(
                      children: [
                        IconButton(
                          icon: const Icon(Icons.arrow_back_rounded),
                          onPressed: () => Navigator.pop(context),
                        ),
                        Text(
                          "Kota – $provinsiDipilih",
                          style: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 16),

                  // LIST KOTA
                  Expanded(
                    child: ListView.builder(
                      itemCount: kotaList.length,
                      itemBuilder: (context, index) {
                        return Padding(
                          padding: const EdgeInsets.only(bottom: 8),
                          child: GestureDetector(
                            onTap: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (_) => KecamatanPage(
                                    provinsi: provinsiDipilih,
                                    kota: kotaList[index],
                                  ),
                                ),
                              );
                            },
                            child: Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 16,
                                vertical: 12,
                              ),
                              decoration: BoxDecoration(
                                color: const Color(0xFFD9F4F3),
                                borderRadius: BorderRadius.circular(10),
                                boxShadow: [
                                  BoxShadow(
                                    color: Colors.black.withOpacity(0.08),
                                    blurRadius: 4,
                                    offset: const Offset(0, 2),
                                  ),
                                ],
                              ),
                              child: Text(
                                kotaList[index].toUpperCase(),
                                style: const TextStyle(
                                  fontWeight: FontWeight.w600,
                                  letterSpacing: 0.3,
                                ),
                              ),
                            ),
                          ),
                        );
                      },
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
