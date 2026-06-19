import 'package:flutter/material.dart';

class Chat2 extends StatelessWidget {
  const Chat2({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffF5EFE6),
      body: Stack(
        children: [
          // 🌊 Wave background atas (remang)
          Positioned(
            top: 0,
            left: 0,
            right: 150,
            child: Opacity(
              opacity: 0.4,
              child: Image.asset(
                'assets/images/wavebiru.png',
                fit: BoxFit.fitWidth,
                height: 200,
              ),
            ),
          ),

          // 🌊 Wave background bawah
          Positioned(
            bottom: 0,
            right: 0,
            child: Image.asset(
              'assets/images/wavekuning.png',
              fit: BoxFit.fitWidth,
              width: MediaQuery.of(context).size.width * 0.9,
            ),
          ),

          // 💬 Konten utama
          SafeArea(
            child: Column(
              children: [
                // 🔹 HEADER
                Padding(
                  padding: const EdgeInsets.only(
                    top: 20,
                    left: 15,
                    right: 15,
                    bottom: 10,
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      // Tombol back
                      GestureDetector(
                        onTap: () {
                          Navigator.pop(context); // ✔️ sudah benar
                        },
                        child: Container(
                          decoration: const BoxDecoration(
                            color: Color(0xffFFEEAC),
                            shape: BoxShape.circle,
                          ),
                          padding: const EdgeInsets.all(6),
                          child: const Icon(
                            Icons.arrow_back_ios,
                            color: Colors.black,
                            size: 20,
                          ),
                        ),
                      ),

                      // Profil + nama + status
                      Expanded(
                        child: Row(
                          children: [
                            const SizedBox(width: 10),
                            const CircleAvatar(
                              radius: 22,
                              backgroundColor: Color.fromARGB(255, 226, 96, 96),
                              child: Icon(
                                Icons.person,
                                color: Color.fromARGB(255, 252, 244, 244),
                                size: 30,
                              ),
                            ),
                            const SizedBox(width: 10),
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: const [
                                Text(
                                  "Luckypetshop",
                                  style: TextStyle(
                                    fontWeight: FontWeight.bold,
                                    fontSize: 15,
                                    color: Colors.black,
                                  ),
                                ),
                                SizedBox(height: 2),
                                Text(
                                  "online",
                                  style: TextStyle(
                                    fontSize: 13,
                                    color: Colors.green,
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),

                      // Menu titik tiga
                      const Icon(Icons.more_vert, color: Colors.black),
                    ],
                  ),
                ),

                // Garis pemisah
                Container(
                  width: double.infinity,
                  height: 1,
                  color: Colors.black.withOpacity(0.2),
                ),

                // 💬 AREA CHAT
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.only(
                      top: 20,
                      left: 20,
                      right: 20,
                    ),
                    child: ListView(
                      padding: const EdgeInsets.only(bottom: 10),
                      children: [
                        _buildUserMessage(
                          "Halo kak.... Apakah produk susu kitten Growssy nya ready?",
                        ),
                        _buildShopMessage(
                          "Hi kak..\nuntuk produk itu ready ya kak....",
                        ),
                        _buildUserMessage(
                          "kalau saya beli lebih dari 1 kardus apakah masih ada juga kak stoknya?",
                        ),
                        _buildUserMessage(
                          "apakah estimasi pengiriman akan lebih lama kak?",
                        ),
                        _buildShopMessage(
                          "Kami memiliki stoknya ya kak,\ndan juga untuk estimasi pengiriman akan bertambah ya waktunya",
                        ),
                        _buildUserMessage("baikkk terima kasih kakkk!!!!"),
                      ],
                    ),
                  ),
                ),

                // 📩 INPUT PESAN
                Container(
                  margin: const EdgeInsets.all(16),
                  padding: const EdgeInsets.symmetric(horizontal: 15),
                  height: 50,
                  decoration: BoxDecoration(
                    color: const Color(0xffE5DBDB),
                    borderRadius: BorderRadius.circular(30),
                  ),
                  child: Row(
                    children: [
                      Expanded(
                        child: TextField(
                          style: const TextStyle(fontSize: 14),
                          decoration: InputDecoration(
                            hintText: "kirim pesan",
                            hintStyle: TextStyle(
                              color: Colors.grey[600],
                              fontSize: 13,
                            ),
                            border: InputBorder.none,
                          ),
                        ),
                      ),
                      const SizedBox(width: 10),
                      Container(
                        height: 38,
                        width: 38,
                        decoration: const BoxDecoration(
                          color: Color(0xffA8DADC),
                          shape: BoxShape.circle,
                        ),
                        child: const Icon(
                          Icons.send,
                          color: Colors.white,
                          size: 20,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // 🟨 Bubble chat user
  Widget _buildUserMessage(String text) {
    return Align(
      alignment: Alignment.centerRight,
      child: Container(
        margin: const EdgeInsets.only(bottom: 14),
        padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 10),
        constraints: const BoxConstraints(maxWidth: 260),
        decoration: const BoxDecoration(
          color: Color(0xffFFEEAC),
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(12),
            topRight: Radius.circular(18),
            bottomLeft: Radius.circular(10),
          ),
        ),
        child: Text(
          text,
          style: const TextStyle(
            fontSize: 14.5,
            color: Colors.black,
            height: 1.4,
          ),
        ),
      ),
    );
  }

  // 🟦 Bubble chat toko
  Widget _buildShopMessage(String text) {
    return Align(
      alignment: Alignment.centerLeft,
      child: Container(
        margin: const EdgeInsets.only(bottom: 14),
        padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 10),
        constraints: const BoxConstraints(maxWidth: 260),
        decoration: const BoxDecoration(
          color: Color(0xffA8DADC),
          borderRadius: BorderRadius.only(
            topRight: Radius.circular(12),
            topLeft: Radius.circular(18),
            bottomRight: Radius.circular(10),
          ),
        ),
        child: Text(
          text,
          style: const TextStyle(
            fontSize: 14.5,
            color: Colors.black,
            height: 1.4,
          ),
        ),
      ),
    );
  }
}
