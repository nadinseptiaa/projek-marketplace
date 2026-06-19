import 'package:flutter/material.dart';
import 'package:flutter_application_1/navbar.dart';


class NotificationScreen extends StatelessWidget {
  const NotificationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 243, 237, 216),
      appBar: AppBar(
        backgroundColor: const Color.fromARGB(255, 243, 237, 216),
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () {
            Navigator.pop(context);
          },
        ),
        centerTitle: true,
        title: const Text('Notifikasi', style: TextStyle(color: Colors.black)),
      ),

      // BODY
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildNotificationSection(
              title: 'Pesanan Belum Dibayar',
              content:
                  'Pesanan 2356N34AB dengan No Resi PWKT2356 saat ini masih belum dibayar.',
            ),

            const SizedBox(height: 24),

            _buildNotificationSection(
              title: 'Ulasan Baru',
              content:
                  'Pesanan 2356N34AB dengan No Resi PWKT2356 memberi ulasan pada produk Anda.',
            ),
          ],
        ),
      ),

      // NAVBAR BENAR
      bottomNavigationBar: const BottomNavBar(currentIndex: 2),
    );
  }

  // WIDGET UNTUK ITEM NOTIFIKASI
  Widget _buildNotificationSection({
    required String title,
    required String content,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: const TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: Colors.black87,
          ),
        ),
        const SizedBox(height: 8),
        Container(
          width: double.infinity,
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: const Color.fromARGB(255, 236, 228, 145),
            borderRadius: BorderRadius.circular(8),
            boxShadow: [
              BoxShadow(
                color: Colors.grey.withOpacity(0.2),
                blurRadius: 4,
                offset: const Offset(0, 2),
              ),
            ],
          ),
          child: Row(
            children: [
              const Padding(
                padding: EdgeInsets.only(right: 12.0),
                child: Icon(
                  Icons.arrow_forward_ios,
                  size: 16,
                  color: Colors.grey,
                ),
              ),
              Expanded(
                child: Text(
                  content,
                  style: const TextStyle(fontSize: 14, color: Colors.black87),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
