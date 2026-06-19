import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:pawketpembeli/views/alamat/alamatpengiriman.dart';
import 'package:pawketpembeli/views/chat/chat1.dart';
import 'package:pawketpembeli/views/chat/pesanan.dart';
import 'package:pawketpembeli/views/chat/ubahprofile.dart';
import 'package:pawketpembeli/views/keranjang/keranjang.dart';
import 'package:pawketpembeli/views/komponenprofile/bantuan.dart';
import 'package:pawketpembeli/views/komponenprofile/metode_pembayaran.dart';
import 'package:pawketpembeli/views/komponenprofile/rating.dart';
import 'package:pawketpembeli/views/komponenprofile/riwayat_pembayaran.dart';
import 'package:pawketpembeli/views/login/notifikasi.dart';
import 'package:pawketpembeli/views/navbar.dart';
import 'package:pawketpembeli/views/login/login.dart'; // sesuaikan path login pembeli

class Profile extends StatefulWidget {
  const Profile({super.key});

  @override
  State<Profile> createState() => _ProfileState();
}

class _ProfileState extends State<Profile> {
  bool showLogoutPopup = false;

  // ─── Logout Firebase ───────────────────────────────────────────────────────
  Future<void> _logout() async {
    try {
      await FirebaseAuth.instance.signOut();
      if (!mounted) return;

      // Tutup popup lalu navigasi ke halaman login, hapus semua route sebelumnya
      Navigator.pushAndRemoveUntil(
        context,
        MaterialPageRoute(builder: (_) => const LoginPembeliPage()),
        (route) => false, // hapus semua history
      );
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Gagal logout: ${e.toString()}'),
          backgroundColor: Colors.redAccent,
          behavior: SnackBarBehavior.floating,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10),
          ),
          margin: const EdgeInsets.all(12),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    SystemChrome.setEnabledSystemUIMode(SystemUiMode.manual, overlays: []);

    // Ambil data user yang sedang login dari Firebase Auth
    final User? currentUser = FirebaseAuth.instance.currentUser;
    final String displayName = currentUser?.displayName ?? 'User';
    final String email = currentUser?.email ?? '-';

    return Scaffold(
      backgroundColor: const Color(0xffF5EFE6),
      bottomNavigationBar: const BottomNavBar(currentIndex: 3),
      body: Stack(
        children: [
          // BACKGROUND WAVES
          Positioned(
            top: 0,
            left: 0,
            right: 150,
            child: Image.asset(
              'assets/images/wavebiru.png',
              height: 200,
              fit: BoxFit.fitWidth,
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
            child: Column(
              children: [
                const SizedBox(height: 15),

                // HEADER
                Container(
                  margin: const EdgeInsets.symmetric(horizontal: 20),
                  padding: const EdgeInsets.all(15),
                  decoration: BoxDecoration(
                    color: const Color(0xffFFF9F4),
                    borderRadius: BorderRadius.circular(20),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.1),
                        blurRadius: 4,
                        offset: const Offset(0, 2),
                      ),
                    ],
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
                        children: [
                          GestureDetector(
                            onTap: () => Navigator.pop(context),
                            child: Container(
                              decoration: const BoxDecoration(
                                color: Color(0xffFFEEAC),
                                shape: BoxShape.circle,
                              ),
                              padding: const EdgeInsets.all(6),
                              child: const Icon(Icons.arrow_back, size: 20),
                            ),
                          ),
                          const SizedBox(width: 10),
                          const Text(
                            "Profile Saya",
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 18,
                              color: Colors.black,
                            ),
                          ),
                        ],
                      ),
                      Row(
                        children: [
                          IconButton(
                            onPressed: () => Navigator.push(
                              context,
                              MaterialPageRoute(builder: (_) => Chat1()),
                            ),
                            icon: const Icon(Icons.email_outlined),
                          ),
                          const SizedBox(width: 15),
                          IconButton(
                            onPressed: () => Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (_) => HalamanKeranjang(),
                              ),
                            ),
                            icon: const Icon(Icons.shopping_cart_outlined),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 20),

                // PROFILE BOX
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 30),
                  child: Row(
                    children: [
                      Container(
                        width: 70,
                        height: 70,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(50),
                          image: const DecorationImage(
                            image: AssetImage('assets/images/profile.png'),
                            fit: BoxFit.cover,
                          ),
                        ),
                      ),
                      const SizedBox(width: 15),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            displayName,
                            style: const TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 16,
                            ),
                          ),
                          Text(email, style: const TextStyle(fontSize: 13)),
                        ],
                      ),
                      const Spacer(),
                      IconButton(
                        onPressed: () => Navigator.push(
                          context,
                          MaterialPageRoute(builder: (_) => Ubahprofil()),
                        ),
                        icon: const Icon(Icons.edit_outlined),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 25),

                // MENU PROFILE
                Expanded(
                  child: SingleChildScrollView(
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    child: Column(
                      children: [
                        _buildProfileMenu(
                          Icons.list_alt,
                          "Pesanan Saya",
                          () => Navigator.push(
                            context,
                            MaterialPageRoute(builder: (_) => const Pesanan()),
                          ),
                        ),
                        _buildProfileMenu(
                          Icons.location_on_outlined,
                          "Alamat Pengiriman",
                          () => Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => const AlamatPengirimanPage(),
                            ),
                          ),
                        ),
                        _buildProfileMenu(
                          Icons.credit_card_outlined,
                          "Metode Pembayaran",
                          () => Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => const MetodePembayaranPage(),
                            ),
                          ),
                        ),
                        _buildProfileMenu(
                          Icons.notifications_none,
                          "Notifikasi",
                          () => Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => const NotifikasiPage(),
                            ),
                          ),
                        ),
                        _buildProfileMenu(
                          Icons.history,
                          "Riwayat Pemesanan",
                          () => Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => const RiwayatPemesananPage(),
                            ),
                          ),
                        ),
                        _buildProfileMenu(
                          Icons.help_outline,
                          "Bantuan",
                          () => Navigator.push(
                            context,
                            MaterialPageRoute(builder: (_) => const Bantuan()),
                          ),
                        ),
                        _buildProfileMenu(
                          Icons.favorite_border,
                          "Nilai Kami!",
                          () => Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => const NilaiKami(),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),

                const SizedBox(height: 20),

                // LOGOUT BUTTON
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 50),
                  child: GestureDetector(
                    onTap: () => setState(() => showLogoutPopup = true),
                    child: Container(
                      height: 48,
                      decoration: BoxDecoration(
                        color: const Color(0xffA8DADC),
                        borderRadius: BorderRadius.circular(25),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: const [
                          Icon(Icons.logout, color: Colors.black87),
                          SizedBox(width: 8),
                          Text(
                            "Log Out",
                            style: TextStyle(
                              color: Colors.black87,
                              fontWeight: FontWeight.w600,
                              fontSize: 14,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),

                const SizedBox(height: 20),
              ],
            ),
          ),

          // POPUP LOGOUT
          if (showLogoutPopup) _buildLogoutPopup(),
        ],
      ),
    );
  }

  Widget _buildProfileMenu(IconData icon, String title, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.only(bottom: 12),
        padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 15),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(14),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.05),
              blurRadius: 4,
              offset: const Offset(0, 3),
            ),
          ],
        ),
        child: Row(
          children: [
            Icon(icon, color: Colors.black87, size: 22),
            const SizedBox(width: 15),
            Expanded(
              child: Text(
                title,
                style: const TextStyle(fontSize: 14, color: Colors.black),
              ),
            ),
            const Icon(
              Icons.arrow_forward_ios,
              size: 18,
              color: Colors.black87,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildLogoutPopup() {
    return Container(
      color: Colors.black45, // overlay gelap di belakang popup
      child: Center(
        child: Container(
          padding: const EdgeInsets.all(20),
          margin: const EdgeInsets.symmetric(horizontal: 40),
          decoration: BoxDecoration(
            color: const Color(0xffFFF2B5),
            borderRadius: BorderRadius.circular(20),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(Icons.logout, size: 40),
              const SizedBox(height: 10),
              const Text(
                "Keluar",
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
              ),
              const SizedBox(height: 6),
              const Text(
                "Yakin kamu mau keluar?",
                style: TextStyle(fontSize: 14),
              ),
              const SizedBox(height: 14),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  // ✅ TOMBOL "Ya" — panggil _logout(), bukan Navigator.pop()
                  GestureDetector(
                    onTap: _logout,
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 25,
                        vertical: 8,
                      ),
                      decoration: BoxDecoration(
                        color: const Color(0xffA8DADC),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: const Text(
                        "Ya",
                        style: TextStyle(fontWeight: FontWeight.w600),
                      ),
                    ),
                  ),
                  const SizedBox(width: 20),
                  //
                  GestureDetector(
                    onTap: () => setState(() => showLogoutPopup = false),
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 25,
                        vertical: 8,
                      ),
                      decoration: BoxDecoration(
                        color: const Color(0xffD9D9D9),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: const Text(
                        "Tidak",
                        style: TextStyle(fontWeight: FontWeight.w600),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
