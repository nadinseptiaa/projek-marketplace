import 'package:flutter/material.dart';
import 'package:pawketpembeli/views/alamat/provinsi.dart';
import 'package:pawketpembeli/views/chat/profile.dart';

class AlamatFormPage extends StatelessWidget {
  const AlamatFormPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8F3E8),
      body: Stack(
        children: [
          // === BACKGROUND GELOMBANG ===
          Positioned(
            top: 0,
            left: 0,
            right: 0,
            child: Image.asset(
              'assets/images/wavebiru.png', // ganti sesuai path kamu
              fit: BoxFit.fitWidth,
              height: 250,
            ),
          ),
          Positioned(
            bottom: 0,
            right: 0,
            child: Image.asset(
              'assets/images/wavekuning.png', // ganti sesuai path kamu
              fit: BoxFit.fitWidth,
              width: MediaQuery.of(context).size.width * 0.9,
            ),
          ),

          // === KONTEN UTAMA ===
          SafeArea(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 82),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // === HEADER ===
                  Container(
                    padding: const EdgeInsets.symmetric(vertical: 10),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(16),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.1),
                          blurRadius: 1,
                          offset: const Offset(0, 3),
                        ),
                      ],
                    ),
                    child: Row(
                      children: [
                        IconButton(
                          icon: const Icon(Icons.arrow_back_rounded),
                          onPressed: () {
                            Navigator.pop(context);
                          },
                        ),
                        const Text(
                          'Alamat Pengiriman',
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 18,
                          ),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 25),

                  // === FORM INPUT ===
                  const _LabelText(text: 'Nama Lengkap :'),
                  const _TextFieldWidget(),
                  const SizedBox(height: 12),

                  const _LabelText(text: 'Nomor Telepon :'),
                  const _TextFieldWidget(),
                  const SizedBox(height: 12),

                  const _LabelText(
                    text: 'Provinsi, Kota, Kecamatan, Kode Pos :',
                  ),
                  _TextFieldWidget(
                    suffixIcon: IconButton(
                      icon: const Icon(
                        Icons.arrow_forward_ios_rounded,
                        size: 16,
                      ),
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => ProvinsiPage(),
                          ),
                        );
                      },
                    ),
                  ),
                  const SizedBox(height: 12),

                  const _LabelText(text: 'Nama Jalan, Gedung, No. Rumah :'),
                  const _TextFieldWidget(),
                  const SizedBox(height: 12),

                  const _LabelText(text: 'Detail Lainnya :'),
                  const _TextFieldWidget(maxLines: 3),

                  const SizedBox(height: 40),

                  // === TOMBOL SIMPAN ===
                  Center(
                    child: SizedBox(
                      width: MediaQuery.of(context).size.width * 0.8,
                      height: 50,
                      child: ElevatedButton(
                        onPressed: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(builder: (context) => Profile()),
                          );
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFF9DE0D4),
                          foregroundColor: Colors.white,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                          elevation: 4,
                        ),
                        child: const Text(
                          'SIMPAN',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                            letterSpacing: 1.0,
                          ),
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(height: 60),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// === Widget Label Teks ===
class _LabelText extends StatelessWidget {
  final String text;
  const _LabelText({required this.text});

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style: const TextStyle(
        fontSize: 13,
        fontWeight: FontWeight.w500,
        color: Colors.black87,
      ),
    );
  }
}

// === Widget Text Field ===
class _TextFieldWidget extends StatelessWidget {
  final int maxLines;
  final Widget? suffixIcon;

  const _TextFieldWidget({this.maxLines = 1, this.suffixIcon, super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: const Color(0xFFD9F4F3),
        borderRadius: BorderRadius.circular(10),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 4,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: TextField(
        maxLines: maxLines,
        decoration: InputDecoration(
          border: InputBorder.none,
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 12,
            vertical: 10,
          ),
          suffixIcon: suffixIcon,
        ),
      ),
    );
  }
}
