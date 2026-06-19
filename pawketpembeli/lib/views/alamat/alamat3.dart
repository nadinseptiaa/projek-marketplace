import 'package:flutter/material.dart';

class KodePosPage extends StatefulWidget {
  final String provinsi;
  final String kota;
  final String kecamatan;

  const KodePosPage({
    super.key,
    required this.provinsi,
    required this.kota,
    required this.kecamatan,
  });

  @override
  State<KodePosPage> createState() => _KodePosPageState();
}

class _KodePosPageState extends State<KodePosPage> {
  late final TextEditingController _kodePosController;

  @override
  void initState() {
    super.initState();
    _kodePosController = TextEditingController(text: '24353');
  }

  @override
  void dispose() {
    _kodePosController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F1E8),
      body: Stack(
        children: [
          // background dekorasi atas
          Positioned(
            top: 0,
            left: 0,
            right: 0,
            child: Image.asset(
              'assets/images/wavebiru.png',
              fit: BoxFit.fitWidth,
              height: 290,
            ),
          ),

          // background dekorasi bawah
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
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Tombol kembali dan judul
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
                          onPressed: () {
                            Navigator.of(context).pop();
                          },
                        ),
                      ),
                      const SizedBox(width: 12),
                      const Text(
                        "Kode Pos",
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 30),

                  // TextField kode pos
                  Container(
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.7),
                      borderRadius: BorderRadius.circular(12),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.1),
                          blurRadius: 4,
                          offset: const Offset(2, 2),
                        ),
                      ],
                    ),
                    child: TextField(
                      controller: _kodePosController,
                      keyboardType: TextInputType.number,
                      decoration: const InputDecoration(
                        contentPadding: EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 8,
                        ),
                        border: InputBorder.none,
                      ),
                    ),
                  ),

                  const SizedBox(height: 40),

                  // Tombol SIMPAN & KIRIM DATA BALIK
                  Center(
                    child: ElevatedButton(
                      onPressed: () {
                        Navigator.pop(context, {
                          "provinsi": widget.provinsi,
                          "kota": widget.kota,
                          "kecamatan": widget.kecamatan,
                          "kodepos": _kodePosController.text,
                        });
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF9DE0D4),
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(
                          horizontal: 40,
                          vertical: 12,
                        ),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ),
                      child: const Text(
                        "SIMPAN",
                        style: TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.bold,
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
}
