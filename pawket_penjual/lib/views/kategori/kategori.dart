import 'package:flutter/material.dart';
import 'package:flutter_application_1/views/login/profil.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Semua Kategori',
      theme: ThemeData(
        primaryColor: const Color(0xFFF9F4EE),
        scaffoldBackgroundColor: const Color(0xFFF9F4EE),
        textTheme: const TextTheme(bodyMedium: TextStyle(color: Colors.black)),
      ),
      home: const SemuaKategoriPage(),
    );
  }
}

class SemuaKategoriPage extends StatelessWidget {
  const SemuaKategoriPage({super.key});

  final List<Map<String, String>> produk = const [
    {
      "image": "assets/images/probiotik.png",
      "nama": "Pethonesty Digestive Probiotics For Cat + Immune...",
      "harga": "Rp. 118.000",
      "terjual": "167 Terjual",
    },
    {
      "image": "assets/images/tempat_makan.png",
      "nama": "Tempat Makan Kucing/Anjing Bahan Keramik...",
      "harga": "Rp. 43.598",
      "terjual": "230 Terjual",
    },
    {
      "image": "assets/images/kitten.png",
      "nama": "Susu Kitten Growssy 20 Gr Untuk Anak Kucing",
      "harga": "Rp. 5.000",
      "terjual": "57Rb+ Terjual",
    },
    {
      "image": "assets/images/dog_food.png",
      "nama": "Pedigree Adult Dog Food Makanan Anjing 1.5Kg",
      "harga": "Rp. 75.598",
      "terjual": "200 Terjual",
    },
    {
      "image": "assets/images/whiskas.png",
      "nama": "Whiskas Adult Junior Pouch Sachet 85 Gram Makan...",
      "harga": "Rp. 6.480",
      "terjual": "317 Terjual",
    },
    {
      "image": "assets/images/mainan.png",
      "nama": "Mainan Anjing gigitan kunyah Chew Plush toy...",
      "harga": "Rp. 12.500",
      "terjual": "137 Terjual",
    },
    {
      "image": "assets/images/royal_kitten.png",
      "nama": "Royal Canin Kitten Makanan Kucing Anak 400 gr",
      "harga": "Rp. 55.000",
      "terjual": "150 Terjual",
    },
    {
      "image": "assets/images/tikus.png",
      "nama": "Dog Carrier Tas Kandang Anjing Kucing Travel...",
      "harga": "Rp. 150.000",
      "terjual": "87 Terjual",
    },
    {
      "image": "assets/images/meo_tuna.png",
      "nama": "Me-O Cat Food Makanan Kucing Dewasa Tuna 1.1Kg",
      "harga": "Rp. 45.000",
      "terjual": "123 Terjual",
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF9F4EE),
      appBar: AppBar(
        elevation: 0,
        backgroundColor: const Color(0xFFF9F4EE),
        leading: IconButton(
          icon: const Icon(
            Icons.arrow_back_ios_new_rounded,
            color: Colors.black,
          ),
          onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => ProfilePage()),
            );
          },
        ),
        title: Text(
          "Semua kategori",
          style: const TextStyle(
            fontWeight: FontWeight.w700,
            color: Colors.black,
          ),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        child: GridView.builder(
          itemCount: produk.length,
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            mainAxisSpacing: 16,
            crossAxisSpacing: 12,
            childAspectRatio: 0.68,
          ),
          itemBuilder: (context, index) {
            final item = produk[index];
            return Container(
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
                boxShadow: [
                  BoxShadow(
                    color: Colors.grey.withOpacity(0.1),
                    spreadRadius: 2,
                    blurRadius: 6,
                    offset: const Offset(0, 2),
                  ),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  ClipRRect(
                    borderRadius: const BorderRadius.vertical(
                      top: Radius.circular(16),
                    ),
                    child: Image.asset(
                      item["image"]!,
                      height: 110,
                      width: double.infinity,
                      fit: BoxFit.cover,
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 8,
                      vertical: 6,
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          item["nama"]!,
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          item["harga"]!,
                          style: const TextStyle(
                            fontSize: 13,
                            fontWeight: FontWeight.w700,
                            color: Colors.redAccent,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          item["terjual"]!,
                          style: const TextStyle(
                            fontSize: 11,
                            color: Colors.grey,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            );
          },
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        selectedItemColor: Colors.black,
        unselectedItemColor: Colors.grey,
        showUnselectedLabels: true,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home_outlined),
            label: 'Home',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.chat_outlined),
            label: 'Chat',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.notifications_outlined),
            label: 'Notifikasi',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person_outline),
            label: 'Profil',
          ),
        ],
      ),
    );
  }
}
