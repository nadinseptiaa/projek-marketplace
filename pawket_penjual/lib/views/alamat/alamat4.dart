import 'package:flutter/material.dart';

void main() {
  runApp(AlamatPengiriman1App());
}

class AlamatPengiriman1App extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: AlamatPengirimanPage(),
    );
  }
}

class AlamatPengirimanPage extends StatelessWidget {
  final TextEditingController namaController = TextEditingController(
    text: "User2",
  );
  final TextEditingController telpController = TextEditingController(
    text: "(+62) 854 5567 2234",
  );
  final TextEditingController alamatController = TextEditingController(
    text: "Jalan Medan Banda Aceh Gang Lorong Kelapa Gading No. 3,\nDusun D",
  );
  final TextEditingController detailController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F1E8), // Warna krem lembut
      body: Stack(
        children: [
          // Dekorasi background
          Positioned(
            top: 0,
            left: 0,
            child: Image.asset(
              'assets/images/Ellipse 4.png',
              fit: BoxFit.fitWidth,
              height: 250,
            ),
          ),
          Positioned(
            top: 0,
            left: 0,
            child: Image.asset(
              'assets/images/Ellipse 4.png',
              fit: BoxFit.fitWidth,
              height: 300,
            ),
          ),

          Positioned(
            bottom: 0,
            right: 0,
            child: Image.asset(
              'assets/images/Ellipse 5.png',
              fit: BoxFit.fitWidth,
              width: MediaQuery.of(context).size.width * 0.9,
            ),
          ),
          SafeArea(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Header
                  Row(
                    children: [
                      Container(
                        decoration: BoxDecoration(
                          color: const Color(0xFFFFF4B2),
                          shape: BoxShape.circle,
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.1),
                              blurRadius: 4,
                              offset: const Offset(2, 2),
                            ),
                          ],
                        ),
                        child: IconButton(
                          icon: const Icon(Icons.arrow_back),
                          onPressed: () => Navigator.pop(context),
                        ),
                      ),
                      const SizedBox(width: 12),
                      const Text(
                        "Alamat Pengiriman",
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 24),

                  // Nama Lengkap
                  const Text("Nama Lengkap :"),
                  const SizedBox(height: 6),
                  _buildInputField(controller: namaController),

                  const SizedBox(height: 16),
                  const Text("Nomor Telepon :"),
                  const SizedBox(height: 6),
                  _buildInputField(controller: telpController),

                  const SizedBox(height: 16),
                  const Text("Provinsi, Kota, Kecamatan, Kode Pos :"),
                  const SizedBox(height: 6),

                  // Field Provinsi dan Kode Pos (non-editable, bisa di-tap)
                  GestureDetector(
                    onTap: () {
                      // Arahkan ke halaman pilih lokasi
                    },
                    child: Container(
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: const Color(0xFFDDF3F3),
                        borderRadius: BorderRadius.circular(10),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.1),
                            blurRadius: 4,
                            offset: const Offset(2, 2),
                          ),
                        ],
                      ),
                      child: const Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Expanded(
                            child: Text(
                              "NANGGROE ACEH DARUSSALAM\nKOTA LHOKSEUMAWE\nMUARA SATU\n24353",
                              style: TextStyle(fontSize: 14),
                            ),
                          ),
                          Icon(Icons.arrow_forward_ios, size: 16),
                        ],
                      ),
                    ),
                  ),

                  const SizedBox(height: 16),
                  const Text("Nama Jalan, Gedung, No. Rumah :"),
                  const SizedBox(height: 6),
                  _buildInputField(controller: alamatController, maxLines: 2),

                  const SizedBox(height: 16),
                  const Text("Detail Lainnya :"),
                  const SizedBox(height: 6),
                  _buildInputField(controller: detailController),

                  const SizedBox(height: 30),

                  // Tombol SIMPAN
                  Center(
                    child: SizedBox(
                      width: double.infinity,
                      height: 50,
                      child: ElevatedButton(
                        onPressed: () {
                          // aksi simpan
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(
                            0xFF91EAD9,
                          ), // hijau pastel
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                          elevation: 3,
                        ),
                        child: const Text(
                          "SIMPAN",
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            letterSpacing: 1,
                            color: Colors.white,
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

  // Fungsi reusable untuk input field
  Widget _buildInputField({
    required TextEditingController controller,
    int maxLines = 1,
  }) {
    return Container(
      decoration: BoxDecoration(
        color: const Color(0xFFDDF3F3),
        borderRadius: BorderRadius.circular(10),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 4,
            offset: const Offset(2, 2),
          ),
        ],
      ),
      child: TextField(
        controller: controller,
        maxLines: maxLines,
        decoration: const InputDecoration(
          border: InputBorder.none,
          contentPadding: EdgeInsets.symmetric(horizontal: 12, vertical: 30),
        ),
      ),
    );
  }
}
