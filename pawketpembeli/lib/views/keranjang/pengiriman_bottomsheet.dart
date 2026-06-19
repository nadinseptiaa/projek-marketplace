import 'package:flutter/material.dart';

class PilihJasaPengirimanBottomSheet extends StatelessWidget {
  const PilihJasaPengirimanBottomSheet({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
      decoration: const BoxDecoration(
        color: Color(0xFFF3ECE3),
        borderRadius: BorderRadius.vertical(top: Radius.circular(30)),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Center(
            child: Container(
              width: 60,
              height: 5,
              margin: const EdgeInsets.only(bottom: 16),
              decoration: BoxDecoration(
                color: Colors.grey[400],
                borderRadius: BorderRadius.circular(10),
              ),
            ),
          ),
          const Text(
            "Pilih Jasa Pengiriman",
            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
          ),
          const SizedBox(height: 20),
          const ItemPengiriman(
            logo: 'assets/images/jne.png',
            nama: 'JNE EXPRESS',
            estimasi: 'Estimasi tiba 10 - 12 September',
            harga: 25000,
          ),
          const ItemPengiriman(
            logo: 'assets/images/jnt.png',
            nama: 'J&T EXPRESS',
            estimasi: 'Estimasi tiba 10 - 11 September',
            harga: 35000,
          ),
          const ItemPengiriman(
            logo: 'assets/images/sicepat.png',
            nama: 'SICEPAT EXPRESS',
            estimasi: 'Estimasi tiba 10 - 14 September',
            harga: 20000,
          ),
          const ItemPengiriman(
            logo: 'assets/images/ninja.png',
            nama: 'NINJA EXPRESS',
            estimasi: 'Estimasi tiba 10 - 20 September',
            harga: 15000,
          ),
          const SizedBox(height: 20),
        ],
      ),
    );
  }
}

class ItemPengiriman extends StatelessWidget {
  final String logo;
  final String nama;
  final String estimasi;
  final int harga;

  const ItemPengiriman({
    super.key,
    required this.logo,
    required this.nama,
    required this.estimasi,
    required this.harga,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Navigator.pop(context, nama);
      },
      child: Container(
        margin: const EdgeInsets.only(bottom: 12),
        padding: const EdgeInsets.all(10),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(14),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.1),
              blurRadius: 5,
              offset: const Offset(2, 3),
            ),
          ],
        ),
        child: Row(
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: Image.asset(
                logo,
                width: 50,
                height: 50,
                fit: BoxFit.contain,
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    nama,
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 15,
                    ),
                  ),
                  Text(
                    estimasi,
                    style: const TextStyle(fontSize: 12, color: Colors.grey),
                  ),
                ],
              ),
            ),
            Text(
              'Rp. ${harga.toString()}',
              style: const TextStyle(
                fontWeight: FontWeight.bold,
                color: Colors.black87,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
