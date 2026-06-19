import 'package:flutter/material.dart';

class Produk extends StatefulWidget {
  const Produk({super.key});

  @override
  State<Produk> createState() => _ProdukState();
}

class _ProdukState extends State<Produk> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffF5EFE6),

      // ✅ AppBar dengan warna 0xffB6E1E0
      appBar: AppBar(
        backgroundColor: const Color(0xffB6E1E0),
        elevation: 0,
        centerTitle: false,
        title: const Text(
          "Produk",
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
            fontSize: 22,
          ),
        ),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white, size: 25),
          onPressed: () {
            Navigator.pop(context);
          },
        ),
      ),

      body: Padding(
        padding: const EdgeInsets.only(top: 20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // 🐾 Card produk
            Row(
              children: [
                const SizedBox(width: 30),
                Container(
                  width: 158,
                  height: 225,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(20),
                    color: const Color(0xffFDFDFD),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.05),
                        blurRadius: 4,
                        offset: const Offset(2, 2),
                      ),
                    ],
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Gambar produk
                      ClipRRect(
                        borderRadius: const BorderRadius.only(
                          topLeft: Radius.circular(20),
                          topRight: Radius.circular(20),
                        ),
                        child: Image.asset(
                          "assets/images/vitamin_kucing.png",
                          fit: BoxFit.cover,
                          height: 130,
                          width: double.infinity,
                        ),
                      ),

                      const SizedBox(height: 8),

                      // Nama produk
                      const Padding(
                        padding: EdgeInsets.symmetric(horizontal: 10),
                        child: Text(
                          "vitamin penggemuk kucing",
                          style: TextStyle(
                            fontSize: 13,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),

                      const SizedBox(height: 5),

                      // Harga
                      const Padding(
                        padding: EdgeInsets.symmetric(horizontal: 10),
                        child: Text(
                          "Rp. 43.598",
                          style: TextStyle(
                            color: Color(0xffF92323),
                            fontWeight: FontWeight.bold,
                            fontSize: 12,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),

            const SizedBox(height: 50),

            // 🩶 Teks "Tidak ada produk lainnya"
            const Center(
              child: Text(
                "Tidak ada produk lainnya",
                style: TextStyle(
                  color: Colors.black54,
                  fontWeight: FontWeight.w600,
                  fontSize: 18,
                ),
              ),
            ),

            const Spacer(),

            // 💛 Tombol "+ Tambah" di kanan bawah
            Padding(
              padding: const EdgeInsets.only(right: 25, bottom: 25),
              child: Align(
                alignment: Alignment.bottomRight,
                child: ElevatedButton(
                  onPressed: () {
                    // Arahkan ke halaman Tambah Produk
                    // Navigator.push(context, MaterialPageRoute(builder: (_) => const Tambahproduk()));
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xffFFE68E),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                    elevation: 3,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 20,
                      vertical: 10,
                    ),
                  ),
                  child: const Text(
                    "+ Tambah",
                    style: TextStyle(
                      color: Colors.black,
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                    ),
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
