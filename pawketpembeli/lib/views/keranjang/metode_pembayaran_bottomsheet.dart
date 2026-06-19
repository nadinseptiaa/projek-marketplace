import 'package:flutter/material.dart';

class PilihMetodePembayaranBottomSheet extends StatefulWidget {
  const PilihMetodePembayaranBottomSheet({super.key});

  @override
  State<PilihMetodePembayaranBottomSheet> createState() =>
      _PilihMetodePembayaranBottomSheetState();
}

class _PilihMetodePembayaranBottomSheetState
    extends State<PilihMetodePembayaranBottomSheet> {
  String? selectedMethod;

  final List<Map<String, dynamic>> metodePembayaran = [
    {
      'nama': 'BANK SYARIAH INDONESIA',
      'logo': 'assets/images/bsi.png',
      'value': 'BSI',
    },
    {'nama': 'QRIS', 'logo': 'assets/images/qris.png', 'value': 'QRIS'},
    {
      'nama': 'Cash On Delivery',
      'logo': 'assets/images/cod.png',
      'value': 'COD',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return DraggableScrollableSheet(
      initialChildSize: 0.8,
      minChildSize: 0.5,
      maxChildSize: 0.9,
      expand: false,
      builder: (context, scrollController) {
        // ✅ Tambahkan Material di sini agar RadioListTile punya Material ancestor
        return Material(
          color: const Color(0xFFF3ECE3),
          borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            child: SingleChildScrollView(
              controller: scrollController,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Garis kecil di atas
                  Center(
                    child: Container(
                      width: 50,
                      height: 5,
                      margin: const EdgeInsets.only(bottom: 12),
                      decoration: BoxDecoration(
                        color: Colors.grey[400],
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                  ),

                  const Text(
                    'Pilih Metode Pembayaran',
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 16),

                  // Daftar metode pembayaran
                  ...metodePembayaran.map((item) {
                    return Container(
                      margin: const EdgeInsets.only(bottom: 10),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(12),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.08),
                            blurRadius: 4,
                            offset: const Offset(2, 3),
                          ),
                        ],
                      ),
                      child: RadioListTile<String>(
                        activeColor: const Color(0xFFF05650),
                        title: Row(
                          children: [
                            Image.asset(
                              item['logo'],
                              width: 60,
                              height: 30,
                              fit: BoxFit.contain,
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Text(
                                item['nama'],
                                style: const TextStyle(
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                            ),
                          ],
                        ),
                        value: item['value'],
                        groupValue: selectedMethod,
                        onChanged: (value) {
                          setState(() {
                            selectedMethod = value;
                          });
                        },
                      ),
                    );
                  }).toList(),

                  const SizedBox(height: 20),

                  // Tombol Selesai
                  Center(
                    child: ElevatedButton(
                      onPressed: selectedMethod == null
                          ? null
                          : () {
                              Navigator.pop(context, selectedMethod);
                            },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFFF1C40F),
                        disabledBackgroundColor: Colors.grey[400],
                        foregroundColor: Colors.black,
                        padding: const EdgeInsets.symmetric(
                          horizontal: 40,
                          vertical: 12,
                        ),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                        elevation: 3,
                      ),
                      child: const Text(
                        "Selesai",
                        style: TextStyle(fontWeight: FontWeight.w600),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
