import 'dart:async';
import 'package:flutter/material.dart';
import 'package:pawketpembeli/views/deskripsi_produk/bedak_hamster.dart';
import 'package:pawketpembeli/views/deskripsi_produk/dog_food.dart';
import 'package:pawketpembeli/views/deskripsi_produk/kitten.dart';
import 'package:pawketpembeli/views/deskripsi_produk/shampoo.dart';
import 'package:pawketpembeli/views/deskripsi_produk/tempat_makan.dart';
import 'package:pawketpembeli/views/deskripsi_produk/tempat_plastik.dart';
import 'package:pawketpembeli/views/deskripsi_produk/toy.dart';
import 'package:pawketpembeli/views/keranjang/keranjang.dart';
import 'package:pawketpembeli/views/login/pencarian.dart';
import 'package:pawketpembeli/views/navbar.dart';

// Import halaman deskripsi

import '../deskripsi_produk/probiotik.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  late PageController bannerController;
  int currentBanner = 0;
  Timer? autoSlideTimer;

  // ===============================
  // LIST GAMBAR BANNER BARU
  // ===============================
  final List<String> bannerList = [
    "assets/images/banner1.png",
    "assets/images/banner2.png",
    "assets/images/banner3.png",
    "assets/images/banner4.png",
    "assets/images/banner5.png",
  ];

  @override
  void initState() {
    super.initState();
    bannerController = PageController(initialPage: 0);

    // AUTO SLIDE BANNER
    autoSlideTimer = Timer.periodic(const Duration(seconds: 3), (_) {
      if (!bannerController.hasClients) return;
      currentBanner = (currentBanner + 1) % bannerList.length;
      bannerController.animateToPage(
        currentBanner,
        duration: const Duration(milliseconds: 400),
        curve: Curves.easeInOut,
      );
    });
  }

  @override
  void dispose() {
    bannerController.dispose();
    autoSlideTimer?.cancel();
    super.dispose();
  }

  // ===============================
  // LIST PRODUK
  // ===============================
  List<Map<String, dynamic>> get sampleProducts => [
    {
      'image': 'assets/images/probiotik.png',
      'name': 'Digestive Probiotic - For Cat',
      'price': 43598,
      'sold': 230,
    },
    {
      'image': 'assets/images/tempat_makan.png',
      'name': 'Tempat Makan Kucing / Anjing - Keramik',
      'price': 43598,
      'sold': 230,
    },
    {
      'image': 'assets/images/kitten.png',
      'name': 'Susu Kitten 20gr',
      'price': 8000,
      'sold': 230,
    },
    {
      'image': 'assets/images/dog_food.png',
      'name': 'Adult Dog Food - Salmon',
      'price': 75598,
      'sold': 200,
    },
    {
      'image': 'assets/images/mainan.png',
      'name': 'Mainan Anjing Gigitan kunyah Chew Plush toy...',
      'price': 12500,
      'sold': 137,
    },
    {
      'image': 'assets/images/tempat_plastik.png',
      'name': 'pet double bowl plastik',
      'price': 25598,
      'sold': 230,
    },
    {
      'image': 'assets/images/bedak_hamster.png',
      'name': 'Bedak Hamster anti gatal dan kutu bedak hamster...',
      'price': 9800,
      'sold': 674,
    },
    {
      'image': 'assets/images/shampoo.png',
      'name': 'DR FLICK Shampoo Kucing Anjing',
      'price': 25000,
      'sold': 266,
    },
  ];

  // Format Harga
  String formatRupiah(int value) {
    final s = value.toString().split('').reversed.join();
    final parts = <String>[];
    for (var i = 0; i < s.length; i += 3) {
      parts.add(s.substring(i, i + 3 > s.length ? s.length : i + 3));
    }
    return 'Rp ${parts.join('.').split('').reversed.join()}';
  }

  @override
  Widget build(BuildContext context) {
    final products = sampleProducts;

    return Scaffold(
      bottomNavigationBar: const BottomNavBar(currentIndex: 0),
      backgroundColor: const Color(0xFFF5EFE6),

      body: SafeArea(
        child: CustomScrollView(
          slivers: [
            // ===============================
            // APPBAR
            // ===============================
            SliverAppBar(
              pinned: true,
              backgroundColor: const Color(0xFFF5EFE6),
              elevation: 0,
              toolbarHeight: 68,
              automaticallyImplyLeading: false,
              flexibleSpace: Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 8,
                ),
                child: Row(
                  children: [
                    Expanded(
                      child: Text(
                        'Halo, User',
                        style: Theme.of(context).textTheme.titleMedium
                            ?.copyWith(
                              fontWeight: FontWeight.w600,
                              color: Colors.black87,
                            ),
                      ),
                    ),
                    IconButton(
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(builder: (_) => const SearchPage()),
                        );
                      },
                      icon: const Icon(
                        Icons.search_outlined,
                        color: Colors.black54,
                      ),
                    ),
                    IconButton(
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => HalamanKeranjang(),
                          ),
                        );
                      },
                      icon: const Icon(
                        Icons.shopping_cart_outlined,
                        color: Colors.black54,
                      ),
                    ),
                  ],
                ),
              ),
            ),

            // ===============================
            // AUTO SLIDE BANNER BARU
            // ===============================
            SliverPadding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              sliver: SliverToBoxAdapter(
                child: Column(
                  children: [
                    // BANNER SLIDER
                    SizedBox(
                      height: 265,
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(16),

                        child: PageView.builder(
                          controller: bannerController,
                          itemCount: bannerList.length,
                          onPageChanged: (i) {
                            setState(() => currentBanner = i);
                          },
                          itemBuilder: (context, index) {
                            return Image.asset(
                              bannerList[index],
                              height: 271,
                              fit: BoxFit.cover,
                            );
                          },
                        ),
                      ),
                    ),

                    const SizedBox(height: 8),

                    // DOT INDICATOR
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: List.generate(
                        bannerList.length,
                        (index) => AnimatedContainer(
                          duration: const Duration(milliseconds: 300),
                          margin: const EdgeInsets.symmetric(horizontal: 4),
                          height: 8,
                          width: currentBanner == index ? 18 : 8,
                          decoration: BoxDecoration(
                            color: currentBanner == index
                                ? Colors.teal
                                : Colors.grey.shade400,
                            borderRadius: BorderRadius.circular(10),
                          ),
                        ),
                      ),
                    ),

                    const SizedBox(height: 24),

                    // HEADER "PRODUK POPULER"
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text(
                          'Produk Populer',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),

            // ===============================
            // GRID PRODUK
            // ===============================
            SliverPadding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              sliver: SliverGrid(
                delegate: SliverChildBuilderDelegate((context, index) {
                  final p = products[index];

                  return ProductCard(
                    imagePath: p['image'],
                    name: p['name'],
                    priceText: formatRupiah(p['price']),
                    sold: p['sold'],
                    onTap: () {
                      switch (p['name']) {
                        case 'Digestive Probiotic - For Cat':
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => const ProbiotikPage(),
                            ),
                          );
                          break;

                        case 'Tempat Makan Kucing / Anjing - Keramik':
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => const TempatMakanPage(),
                            ),
                          );
                          break;

                        case 'Susu Kitten 20gr':
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => const KittenPage(),
                            ),
                          );
                          break;

                        case 'Adult Dog Food - Salmon':
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => const DogFoodPage(),
                            ),
                          );
                          break;

                        case 'Mainan Anjing Gigitan kunyah Chew Plush toy...':
                          Navigator.push(
                            context,
                            MaterialPageRoute(builder: (_) => const ToyPage()),
                          );
                          break;

                        case 'pet double bowl plastik':
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => const TempatPlastikPage(),
                            ),
                          );
                          break;

                        case 'Bedak Hamster anti gatal dan kutu bedak hamster...':
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => const BedakHamsterPage(),
                            ),
                          );
                          break;

                        case 'DR FLICK Shampoo Kucing Anjing':
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => const ShampooPage(),
                            ),
                          );
                          break;

                        default:
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              content: Text("Deskripsi belum tersedia."),
                            ),
                          );
                      }
                    },
                  );
                }, childCount: products.length),
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  mainAxisSpacing: 12,
                  crossAxisSpacing: 12,
                  childAspectRatio: 0.68,
                ),
              ),
            ),

            const SliverPadding(padding: EdgeInsets.only(bottom: 90)),
          ],
        ),
      ),
    );
  }
}

// ===============================
// KARTU PRODUK
// ===============================
class ProductCard extends StatelessWidget {
  final String imagePath;
  final String name;
  final String priceText;
  final int sold;
  final VoidCallback? onTap;

  const ProductCard({
    super.key,
    required this.imagePath,
    required this.name,
    required this.priceText,
    required this.sold,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Column(
          children: [
            Expanded(
              flex: 6,
              child: ClipRRect(
                borderRadius: const BorderRadius.vertical(
                  top: Radius.circular(12),
                ),
                child: Image.asset(
                  imagePath,
                  fit: BoxFit.cover,
                  width: double.infinity,
                ),
              ),
            ),
            Expanded(
              flex: 4,
              child: Padding(
                padding: const EdgeInsets.fromLTRB(10, 10, 10, 8),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      name,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      priceText,
                      style: const TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w700,
                        color: Colors.redAccent,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      '$sold Terjual',
                      style: const TextStyle(fontSize: 11, color: Colors.grey),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
