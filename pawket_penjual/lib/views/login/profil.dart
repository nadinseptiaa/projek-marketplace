import 'package:flutter/material.dart';
import 'package:flutter_application_1/navbar.dart';
import 'package:flutter_application_1/views/kategori/kategori.dart';
import 'package:flutter_application_1/views/kategori/tambahproduk.dart';
import 'package:flutter_application_1/views/login/dashboard.dart';
import 'package:flutter_application_1/views/login/editprofil.dart';
import 'package:flutter_application_1/views/stok/tambahstok.dart';

void main() {
  runApp(const PawKetApp());
}

class PawKetApp extends StatelessWidget {
  const PawKetApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'PawKet',
      debugShowCheckedModeBanner: false,
      home: const ProfilePage(),
    );
  }
}

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF9F2E8),
      appBar: AppBar(
        backgroundColor: const Color(0xFFF9F2E8),
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => SellerDashboard()),
            );
          },
        ),
        title: const Text(
          "Profil",
          style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 10),
        child: Column(
          children: [
            const CircleAvatar(
              radius: 40,
              backgroundColor: Color(0xFFFFE082),
              child: Icon(Icons.person, size: 50, color: Colors.white),
            ),
            const SizedBox(height: 8),
            const Text(
              "PawKet",
              style: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 22,
                color: Color(0xFF333333),
              ),
            ),
            const SizedBox(height: 20),

            // Tombol-tombol utama
            _buildMenuButton(
              icon: Icons.supervised_user_circle_outlined,
              text: "Semua Kategori",
              color: const Color.fromARGB(255, 246, 240, 185),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => SemuaKategoriPage()),
                );
              },
            ),
            const SizedBox(height: 10),
            _buildMenuButton(
              icon: Icons.add_box_rounded,
              text: "Tambah Produk",
              color: const Color.fromARGB(255, 246, 240, 185),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => Tambahproduk()),
                );
              },
            ),
            const SizedBox(height: 10),
            _buildMenuButton(
              icon: Icons.inventory,
              text: "Stok Barang",
              color: const Color.fromARGB(255, 246, 240, 185),
              borderColor: Colors.blue,
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => StokBarang()),
                );
              },
            ),

            const SizedBox(height: 20),

            // Informasi Kontak
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: const Color(0xFFB2DFDB),
                borderRadius: BorderRadius.circular(16),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    "Informasi Kontak",
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
                  ),
                  const SizedBox(height: 10),
                  _buildContactRow(Icons.email, "Email", "User111@gmail.com"),
                  const SizedBox(height: 8),
                  _buildContactRow(Icons.phone, "Telepon", "+62 821-6064-2025"),
                  const SizedBox(height: 8),
                  _buildContactRow(
                    Icons.location_on,
                    "Alamat",
                    "Jln. Medan-Banda Aceh, No 12,\nBatuphat Timur",
                  ),
                  const SizedBox(height: 16),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => EditProfilPage(),
                          ),
                        );
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color.fromARGB(
                          255,
                          230,
                          237,
                          195,
                        ),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ),
                      child: const Text(
                        "Edit Profil",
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
          ],
        ),
      ),

      // Bottom Navigation
      bottomNavigationBar: const BottomNavBar(currentIndex: 3),
    );
  }

  // Fungsi pembuat tombol utama
  static Widget _buildMenuButton({
    required IconData icon,
    required String text,
    required Color color,
    Color borderColor = Colors.transparent,
    required VoidCallback onTap,
  }) {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(30),
        border: Border.all(color: borderColor, width: 2),
      ),
      child: InkWell(
        borderRadius: BorderRadius.circular(30),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 20),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  Icon(icon, color: Colors.black87),
                  const SizedBox(width: 10),
                  Text(
                    text,
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                      color: Colors.black87,
                    ),
                  ),
                ],
              ),
              const Icon(
                Icons.arrow_forward_ios,
                color: Colors.black54,
                size: 16,
              ),
            ],
          ),
        ),
      ),
    );
  }

  // Fungsi pembuat baris informasi kontak
  static Widget _buildContactRow(IconData icon, String title, String subtitle) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(icon, color: Colors.black54),
        const SizedBox(width: 10),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 14,
                ),
              ),
              Text(subtitle, style: const TextStyle(fontSize: 13)),
            ],
          ),
        ),
      ],
    );
  }
}
