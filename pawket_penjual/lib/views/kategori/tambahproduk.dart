import 'package:flutter/material.dart';
import 'package:flutter_application_1/views/kategori/masukkanproduk.dart';

class Tambahproduk extends StatelessWidget {
  const Tambahproduk({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffF5EFE6), // warna krem di seluruh layar
      appBar: AppBar(
        backgroundColor: const Color(0xffA8DADC), // warna biru pastel
        elevation: 0,
        centerTitle: false,
        title: const Text(
          "Tambah Produk",
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
            fontSize: 20,
          ),
        ),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, color: Colors.white, size: 25),
          onPressed: () {
            Navigator.pop(context);
          },
        ),
      ),

      // Body full layar
      body: SafeArea(
        child: Column(
          children: [
            // Bagian tengah (gambar + teks)
            Expanded(
              child: Center(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    // Gambar di tengah
                    Image.asset(
                      'assets/images/Vector.png',
                      width: 110,
                      height: 110,
                      color: const Color(0xff5ED1D1),
                    ),
                    const SizedBox(height: 25),

                    // Teks utama
                    const Text(
                      'Belum ada produk',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                        color: Colors.black87,
                      ),
                    ),
                    const SizedBox(height: 10),

                    // Teks deskripsi
                    const Text(
                      'Tambah produk pertama kamu yukk!',
                      style: TextStyle(fontSize: 14, color: Colors.black54),
                    ),
                  ],
                ),
              ),
            ),

            // Tombol di bawah layar
            Padding(
              padding: const EdgeInsets.only(bottom: 30),
              child: ElevatedButton(
                onPressed: () {
                  // Arahkan ke halaman masukkan produk
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const MasukkanProduk(),
                    ),
                  );
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xffFFE68E),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                  elevation: 2,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 50,
                    vertical: 12,
                  ),
                ),
                child: const Text(
                  "Masukkan Produk",
                  style: TextStyle(
                    color: Colors.black,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
