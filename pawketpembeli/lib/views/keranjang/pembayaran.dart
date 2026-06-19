import 'package:flutter/material.dart';

class PembayaranPage extends StatefulWidget {
  final String metodePembayaran;
  final double totalPembayaran;
  final DateTime batasPembayaran;
  const PembayaranPage({
    super.key,
    required this.metodePembayaran,
    required this.totalPembayaran,
    required this.batasPembayaran,
  });

  @override
  State<PembayaranPage> createState() => _PembayaranPageState();
}

class _PembayaranPageState extends State<PembayaranPage> {
  bool showInstruksi = false;

  // ✅ Tambahkan fungsi popup
  void _showPembayaranBerhasilDialog(BuildContext context) {
    showDialog(
      context: context,
      barrierDismissible: false, // tidak bisa ditutup klik luar
      builder: (context) {
        return Dialog(
          backgroundColor: Colors.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                // Gambar uang di atas popup
                Image.asset(
                  'assets/images/payment_success.png', // ganti sesuai nama file kamu
                  height: 100,
                ),
                const SizedBox(height: 20),
                Text(
                  "Selamat Pembayaran Kamu\nSudah Berhasil !!",
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w700,
                    color: Colors.black87,
                  ),
                ),
                const SizedBox(height: 28),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xff9ED2BE),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(30),
                      ),
                      padding: const EdgeInsets.symmetric(vertical: 12),
                      elevation: 0,
                    ),
                    onPressed: () {
                      Navigator.pop(context); // tutup dialog
                      Navigator.pop(context); // kembali ke halaman sebelumnya
                    },
                    child: const Text(
                      "Kembali",
                      style: TextStyle(
                        fontWeight: FontWeight.w600,
                        color: Colors.black87,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffF5EFE6),
      appBar: AppBar(
        backgroundColor: const Color(0xffF5EFE6),
        elevation: 0,
        centerTitle: true,
        title: const Text(
          "Pembayaran",
          style: TextStyle(fontSize: 14, fontWeight: FontWeight.normal),
        ),
      ),
      body: SingleChildScrollView(
        physics: const BouncingScrollPhysics(),
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Total pembayaran
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black12,
                    blurRadius: 6,
                    offset: const Offset(0, 3),
                  ),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _infoRow("Total Pembayaran", "Rp. 48.598"),
                  const SizedBox(height: 8),
                  _infoRow("Bayar Sebelum", "4 Sep 2025, 20:45"),
                  const Divider(height: 24, thickness: 1.2),

                  // Bank Info
                  Row(
                    children: [
                      Image.asset('assets/images/bsi.png', height: 40),
                      const SizedBox(width: 8),
                      const Text(
                        "BANK SYARIAH INDONESIA",
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.normal,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),

                  // Nomor rekening
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text(
                        "600 0876 5578 2341",
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.normal,
                        ),
                      ),
                      TextButton(
                        onPressed: () {},
                        child: const Text(
                          "SALIN",
                          style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.normal,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 6),
                  const Text(
                    "Diperiksa dalam 10 menit setelah pembayaran berhasil.",
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.normal,
                    ),
                  ),
                  const SizedBox(height: 6),
                  const Text(
                    "Bayar pesanan ke Virtual Account di atas sebelum membuat pesanan kembali dengan nomor tetap sama.",
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.normal,
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 16),

            // Petunjuk transfer section
            GestureDetector(
              onTap: () {
                setState(() {
                  showInstruksi = !showInstruksi;
                });
              },
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 14,
                ),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: Colors.black26),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text(
                      "Petunjuk Transfer mBanking",
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.normal,
                      ),
                    ),
                    Icon(
                      showInstruksi
                          ? Icons.keyboard_arrow_up_rounded
                          : Icons.keyboard_arrow_down_rounded,
                      size: 28,
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 8),

            // Konten instruksi
            if (showInstruksi)
              AnimatedContainer(
                duration: const Duration(milliseconds: 300),
                curve: Curves.easeInOut,
                child: Container(
                  constraints: const BoxConstraints(maxHeight: 250),
                  decoration: BoxDecoration(
                    color: const Color(0xffFFF9E6),
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: Colors.black12),
                  ),
                  padding: const EdgeInsets.all(16),
                  child: SingleChildScrollView(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _step("1", "Pilih Pembayaran"),
                        _step("2", "Pilih e-Commerce > Shopee"),
                        _step(
                          "3",
                          "Pilih Nomor Rekening yang akan kamu gunakan",
                        ),
                        _step(
                          "4",
                          "Pilih Nomor Virtual Account 600 0876 5578 2341 lalu klik Selanjutnya",
                        ),
                        _step("5", "Masukkan PIN Anda dan klik Selanjutnya"),
                        _step(
                          "6",
                          "Periksa informasi di layar, pastikan total benar dan Username sesuai. Jika benar, pilih Kirim",
                        ),
                      ],
                    ),
                  ),
                ),
              ),

            const SizedBox(height: 20),

            // Tombol OK di bawah
            if (showInstruksi)
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.red.shade700,
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  onPressed: () {
                    _showPembayaranBerhasilDialog(
                      context,
                    ); // ✅ panggil popup di sini
                  },
                  child: const Text(
                    "OK",
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.normal,
                    ),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }

  Widget _infoRow(String title, String value) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          title,
          style: const TextStyle(fontSize: 14, fontWeight: FontWeight.normal),
        ),
        Text(
          value,
          style: const TextStyle(fontSize: 14, fontWeight: FontWeight.normal),
        ),
      ],
    );
  }

  Widget _step(String number, String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "$number. ",
            style: const TextStyle(fontSize: 14, fontWeight: FontWeight.normal),
          ),
          Expanded(
            child: Text(
              text,
              style: const TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.normal,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
