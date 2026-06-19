import 'package:flutter/material.dart';
import 'semua_kategori.dart';
import 'makanan.dart';
import 'mainan.dart';
import 'peralatan.dart';
import 'perawatan.dart';
import 'obat.dart';

class SearchPage extends StatefulWidget {
  const SearchPage({super.key});

  @override
  State<SearchPage> createState() => _SearchPageState();
}

class _SearchPageState extends State<SearchPage> {
  final TextEditingController _searchController = TextEditingController();
  String query = "";

  final List<String> produk = [
    "Makanan Kucing",
    "Mainan Anjing",
    "Vitamin Hewan",
    "Pasir Kucing",
    "Tempat Makan",
    "Shampoo Hewan",
    "Obat Kutu",
  ];

  @override
  Widget build(BuildContext context) {
    final hasil = produk
        .where((p) => p.toLowerCase().contains(query.toLowerCase()))
        .toList();

    return Scaffold(
      backgroundColor: const Color(0xFFFFFAF5),
      body: Stack(
        children: [
          // Background atas (biru)
          Positioned(
            top: 0,
            left: 0,
            child: ClipPath(
              clipper: TopWaveClipper(),
              child: Container(
                width: MediaQuery.of(context).size.width,
                height: 180,
                color: const Color(0xFFBFE6E1),
              ),
            ),
          ),

          // Background bawah (kuning)
          Positioned(
            bottom: 0,
            right: 0,
            child: ClipPath(
              clipper: BottomWaveClipper(),
              child: Container(
                width: MediaQuery.of(context).size.width,
                height: 150,
                color: const Color(0xFFFFE9A9),
              ),
            ),
          ),

          // Konten utama
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Baris atas
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      IconButton(
                        icon: const Icon(
                          Icons.arrow_back_ios_new,
                          color: Colors.brown,
                        ),
                        onPressed: () {
                          Navigator.pop(context);
                        },
                      ),
                      Row(
                        children: const [
                          Icon(
                            Icons.shopping_cart_outlined,
                            color: Colors.brown,
                          ),
                          SizedBox(width: 15),
                          Icon(Icons.search, color: Colors.brown),
                        ],
                      ),
                    ],
                  ),
                  const SizedBox(height: 30),

                  // Search bar
                  Container(
                    decoration: BoxDecoration(
                      color: const Color(0xFFBFE6E1),
                      borderRadius: BorderRadius.circular(25),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.grey.withOpacity(0.3),
                          offset: const Offset(2, 4),
                          blurRadius: 6,
                        ),
                      ],
                    ),
                    child: TextField(
                      controller: _searchController,
                      onChanged: (value) {
                        setState(() {
                          query = value;
                        });
                      },
                      decoration: const InputDecoration(
                        hintText: "Cari produk...",
                        hintStyle: TextStyle(color: Colors.grey),
                        prefixIcon: Icon(Icons.search, color: Colors.grey),
                        border: InputBorder.none,
                        contentPadding: EdgeInsets.symmetric(vertical: 15),
                      ),
                    ),
                  ),
                  const SizedBox(height: 25),

                  // Judul kategori
                  const Text(
                    "Kategori",
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF5C4033),
                    ),
                  ),
                  const SizedBox(height: 15),

                  // Tombol kategori (langsung panggil navigasi)
                  Wrap(
                    spacing: 10,
                    runSpacing: 10,
                    children: [
                      // Semua Kategori
                      ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFFBFE6E1),
                          foregroundColor: Colors.brown,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(25),
                          ),
                          padding: const EdgeInsets.symmetric(
                            horizontal: 20,
                            vertical: 10,
                          ),
                        ),
                        onPressed: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => const SemuaKategoriPage(),
                            ),
                          );
                        },
                        child: const Text("Semua Kategori"),
                      ),

                      // Makanan
                      ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFFBFE6E1),
                          foregroundColor: Colors.brown,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(25),
                          ),
                          padding: const EdgeInsets.symmetric(
                            horizontal: 20,
                            vertical: 10,
                          ),
                        ),
                        onPressed: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => const KategoriMakananPage(),
                            ),
                          );
                        },
                        child: const Text("Makanan"),
                      ),

                      // Mainan
                      ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFFBFE6E1),
                          foregroundColor: Colors.brown,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(25),
                          ),
                          padding: const EdgeInsets.symmetric(
                            horizontal: 20,
                            vertical: 10,
                          ),
                        ),
                        onPressed: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => const KategoriMainanPage(),
                            ),
                          );
                        },
                        child: const Text("Mainan"),
                      ),

                      // Peralatan
                      ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFFBFE6E1),
                          foregroundColor: Colors.brown,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(25),
                          ),
                          padding: const EdgeInsets.symmetric(
                            horizontal: 20,
                            vertical: 10,
                          ),
                        ),
                        onPressed: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) =>
                                  const KategoriPeralatanPage(),
                            ),
                          );
                        },
                        child: const Text("Peralatan"),
                      ),

                      // Perawatan
                      ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFFBFE6E1),
                          foregroundColor: Colors.brown,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(25),
                          ),
                          padding: const EdgeInsets.symmetric(
                            horizontal: 20,
                            vertical: 10,
                          ),
                        ),
                        onPressed: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) =>
                                  const KategoriPerawatanPage(),
                            ),
                          );
                        },
                        child: const Text("Perawatan"),
                      ),

                      // Obat - obatan
                      ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFFBFE6E1),
                          foregroundColor: Colors.brown,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(25),
                          ),
                          padding: const EdgeInsets.symmetric(
                            horizontal: 20,
                            vertical: 10,
                          ),
                        ),
                        onPressed: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => const KategoriObatPage(),
                            ),
                          );
                        },
                        child: const Text("Obat - obatan"),
                      ),
                    ],
                  ),
                  const SizedBox(height: 25),

                  // Hasil pencarian
                  if (query.isNotEmpty)
                    Expanded(
                      child: hasil.isEmpty
                          ? const Center(
                              child: Text(
                                "Tidak ada hasil ditemukan",
                                style: TextStyle(color: Colors.grey),
                              ),
                            )
                          : ListView.builder(
                              itemCount: hasil.length,
                              itemBuilder: (context, index) {
                                return Card(
                                  margin: const EdgeInsets.symmetric(
                                    vertical: 6,
                                  ),
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(12),
                                  ),
                                  child: ListTile(
                                    title: Text(hasil[index]),
                                    trailing: const Icon(
                                      Icons.arrow_forward_ios_rounded,
                                      size: 16,
                                      color: Colors.brown,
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

// Desain wave atas
class TopWaveClipper extends CustomClipper<Path> {
  @override
  Path getClip(Size size) {
    Path path = Path();
    path.lineTo(0, size.height - 40);
    path.quadraticBezierTo(
      size.width / 2,
      size.height,
      size.width,
      size.height - 40,
    );
    path.lineTo(size.width, 0);
    path.close();
    return path;
  }

  @override
  bool shouldReclip(covariant CustomClipper<Path> oldClipper) => false;
}

// Desain wave bawah
class BottomWaveClipper extends CustomClipper<Path> {
  @override
  Path getClip(Size size) {
    Path path = Path();
    path.moveTo(0, 40);
    path.quadraticBezierTo(size.width / 2, 0, size.width, 40);
    path.lineTo(size.width, size.height);
    path.lineTo(0, size.height);
    path.close();
    return path;
  }

  @override
  bool shouldReclip(covariant CustomClipper<Path> oldClipper) => false;
}
