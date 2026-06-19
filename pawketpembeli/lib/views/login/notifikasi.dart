import 'package:flutter/material.dart';
import 'package:pawketpembeli/views/navbar.dart';

class NotifikasiPage extends StatelessWidget {
  const NotifikasiPage({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Map<String, String>> notifikasiList = [
      {
        'judul': 'pesanan tiba',
        'isi':
            'pesanan 2356N34AB dengan No Resi PWKET2356 saat ini sudah tiba di alamat tujuan',
        'waktu': '13.00',
      },
      {
        'judul': 'pesanan selesai',
        'isi':
            'klik untuk memberi nilai pesanan 2356N34AB paling lambat 12-12-2025',
        'waktu': '15.00',
      },
      {
        'judul': 'update pengiriman pesanan',
        'isi':
            'Estimasi tiba pesanan 2356N34AB telah diperbarui dari 23-09-2025 menjadi 25-09-2025',
        'waktu': 'kemarin, 17.00',
      },
    ];

    return Scaffold(
      backgroundColor: const Color(0xFFF5EFE6),

      // ⬇️ NAVBAR ADA DI SINI
      bottomNavigationBar: const BottomNavBar(currentIndex: 2),

      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // 🟤 Header
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 20, vertical: 20),
              child: Text(
                "Notifikasi",
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: Colors.brown,
                ),
              ),
            ),

            // 📩 Daftar notifikasi
            Expanded(
              child: ListView.builder(
                padding: const EdgeInsets.symmetric(
                  horizontal: 20,
                  vertical: 10,
                ),
                itemCount: notifikasiList.length,
                itemBuilder: (context, index) {
                  final notif = notifikasiList[index];
                  return Padding(
                    padding: const EdgeInsets.only(bottom: 12),
                    child: Container(
                      decoration: BoxDecoration(
                        color: const Color(0xFFFFE9A9),
                        borderRadius: BorderRadius.circular(14),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.grey.withOpacity(0.3),
                            offset: const Offset(2, 3),
                            blurRadius: 5,
                          ),
                        ],
                      ),
                      padding: const EdgeInsets.all(14),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            notif['judul']!,
                            style: const TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 15,
                              color: Colors.brown,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            notif['isi']!,
                            style: const TextStyle(
                              fontSize: 13,
                              color: Colors.black87,
                              height: 1.4,
                            ),
                          ),
                          const SizedBox(height: 6),
                          Align(
                            alignment: Alignment.bottomRight,
                            child: Text(
                              notif['waktu']!,
                              style: const TextStyle(
                                fontSize: 12,
                                color: Colors.brown,
                                fontStyle: FontStyle.italic,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),

            const SizedBox(height: 10),
          ],
        ),
      ),
    );
  }
}
