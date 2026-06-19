import 'package:flutter/material.dart';
import 'package:pawketpembeli/views/alamat/provinsi.dart';
import 'package:pawketpembeli/views/alamat/alamat5.dart';

class AlamatPengirimanPage extends StatefulWidget {
  const AlamatPengirimanPage({super.key});

  @override
  State<AlamatPengirimanPage> createState() => _AlamatPengirimanPageState();
}

class _AlamatPengirimanPageState extends State<AlamatPengirimanPage> {
  final TextEditingController namaController = TextEditingController(
    text: "User2",
  );
  final TextEditingController telpController = TextEditingController(
    text: "(+62) 854 5567 2234",
  );
  final TextEditingController alamatController = TextEditingController(
    text: "",
  );
  final TextEditingController detailController = TextEditingController();

  String? provinsi;
  String? kota;
  String? kecamatan;
  String? kodepos;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F1E8),
      body: Stack(
        children: [
          Positioned(
            top: 0,
            left: 0,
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
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // HEADER
                  Row(
                    children: [
                      Container(
                        decoration: BoxDecoration(
                          color: const Color(0xFFFFF4B2),
                          shape: BoxShape.circle,
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black26,
                              blurRadius: 4,
                              offset: Offset(2, 2),
                            ),
                          ],
                        ),
                        child: IconButton(
                          icon: const Icon(Icons.arrow_back_ios),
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

                  // NAMA
                  const Text("Nama Lengkap :"),
                  _buildInputField(controller: namaController),

                  const SizedBox(height: 16),

                  // TELEPON
                  const Text("Nomor Telepon :"),
                  _buildInputField(controller: telpController),

                  const SizedBox(height: 16),

                  // ALAMAT LOKASI
                  const Text("Provinsi, Kota, Kecamatan, Kode Pos :"),
                  GestureDetector(
                    onTap: () async {
                      final hasil = await Navigator.push(
                        context,
                        MaterialPageRoute(builder: (_) => const ProvinsiPage()),
                      );

                      if (hasil != null) {
                        setState(() {
                          provinsi = hasil["provinsi"];
                          kota = hasil["kota"];
                          kecamatan = hasil["kecamatan"];
                          kodepos = hasil["kodepos"];
                        });

                        alamatController.text =
                            "$provinsi\n$kota\n$kecamatan\n$kodepos";
                      }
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
                            offset: Offset(2, 2),
                          ),
                        ],
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Expanded(
                            child: Text(
                              provinsi == null
                                  ? "Pilih lokasi"
                                  : "$provinsi\n$kota\n$kecamatan\n$kodepos",
                              style: const TextStyle(fontSize: 14),
                            ),
                          ),
                          const Icon(Icons.arrow_forward_ios, size: 16),
                        ],
                      ),
                    ),
                  ),

                  const SizedBox(height: 16),

                  // DETAIL JALAN
                  const Text("Nama Jalan, Gedung, No. Rumah :"),
                  _buildInputField(controller: alamatController, maxLines: 2),

                  const SizedBox(height: 16),

                  const Text("Detail Lainnya :"),
                  _buildInputField(controller: detailController),

                  const SizedBox(height: 30),

                  // TOMBOL SIMPAN
                  SizedBox(
                    width: double.infinity,
                    height: 50,
                    child: ElevatedButton(
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => Alamat5(
                              nama: namaController.text,
                              telp: telpController.text,
                              alamat:
                                  "$provinsi, $kota, $kecamatan, $kodepos\n${alamatController.text}",
                              detail: detailController.text,
                            ),
                          ),
                        );
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF91EAD9),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      child: const Text(
                        "SIMPAN",
                        style: TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                          letterSpacing: 1,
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

  Widget _buildInputField({
    required TextEditingController controller,
    int maxLines = 1,
  }) {
    return Container(
      margin: const EdgeInsets.only(top: 6),
      padding: const EdgeInsets.symmetric(horizontal: 12),
      decoration: BoxDecoration(
        color: const Color(0xFFDDF3F3),
        borderRadius: BorderRadius.circular(10),
      ),
      child: TextField(
        controller: controller,
        maxLines: maxLines,
        decoration: const InputDecoration(
          border: InputBorder.none,
          contentPadding: EdgeInsets.symmetric(vertical: 18),
        ),
      ),
    );
  }
}
