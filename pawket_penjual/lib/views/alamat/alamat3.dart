import 'package:flutter/material.dart';

void main() {
  runApp(const KodePosApp());
}

class KodePosApp extends StatelessWidget {
  const KodePosApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: KodePosPage(),
    );
  }
}

class KodePosPage extends StatefulWidget {
  const KodePosPage({super.key});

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
      backgroundColor: const Color(0xFFF5F1E8), // warna krem lembut
      body: Stack(
        children: [
          // background dekorasi atas
          Positioned(
            top: 0,
            left: 0,
            right: 0,
            child: Image.asset(
              'assets/images/Ellipse 4.png',
              fit: BoxFit.fitWidth,
              height: 290,
            ),
          ),

          // background dekorasi bawah
          Positioned(
            bottom: 0,
            right: 0,
            child: Image.asset(
              'assets/images/Ellipse 5.png',
              fit: BoxFit.fitWidth,
              width: MediaQuery.of(context).size.width * 0.9,
            ),
          ),

          // Konten utama (hanya satu SafeArea yang valid)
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
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
