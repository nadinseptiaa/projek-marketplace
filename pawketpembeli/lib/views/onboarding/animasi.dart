import 'package:flutter/material.dart';
import 'package:pawketpembeli/views/onboarding/onboarding.dart';

// --- PALET WARNA KHUSUS ---
// Warna utama (teal/cyan) untuk tombol dan teks yang disorot
const Color kPrimaryColor = Color(0xFF00ACC1);
// Warna latar belakang yang sangat terang (mirip mint)
const Color kBackgroundColor = Color(0xFFE0F7FA);
// Warna aksen kuning/oranye (digunakan di Onboarding, tetap di sini untuk tema)
const Color kAccentYellow = Color(0xFFFFB300);
// Warna teks gelap
const Color kDarkText = Color(0xFF263238);
// Ikon Paw Print (Placeholder untuk aset kustom)
const IconData kPawIcon = Icons.pets;

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'PawKet Splash & Onboarding',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSwatch(
          primarySwatch: MaterialColor(kPrimaryColor.value, const <int, Color>{
            50: Color(0xFFE0F7FA),
            100: Color(0xFFB2EBF2),
            200: Color(0xFF80DEEA),
            300: Color(0xFF4DD0E1),
            400: Color(0xFF26C6DA),
            500: Color(0xFF00BCD4),
            600: Color(0xFF00ACC1),
            700: Color(0xFF0097A7),
            800: Color(0xFF00838F),
            900: Color(0xFF006064),
          }),
        ).copyWith(secondary: kAccentYellow),
        textTheme: const TextTheme(
          bodyLarge: TextStyle(color: kDarkText),
          bodyMedium: TextStyle(color: kDarkText),
        ),
        useMaterial3: true,
      ),
      // Mulai dengan SplashScreen
      home: const SplashScreen(),
    );
  }
}

// -----------------------------------------------------------
// 1. SPLASH SCREEN (Dengan Animasi)
// -----------------------------------------------------------

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;

  // Animasi untuk memposisikan oval (awal) dan Paw Icon
  late Animation<double>
  _ovalPositionAnimation; // Menggerakkan oval dari bawah ke tengah
  late Animation<double> _pawScaleAnimation; // Paw membesar/muncul
  late Animation<Offset> _pawSlideAnimation; // Paw bergeser ke kiri
  late Animation<double> _textOpacityAnimation; // Teks PawKet muncul

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(
        milliseconds: 3000,
      ), // Total durasi animasi 3 detik
    );

    // --- Animasi 1: Oval muncul dan hilang (0ms - 500ms) ---
    // Oval akan muncul dari -1.0 (bawah) dan berakhir di 0.0 (tengah layar) dan menghilang.
    _ovalPositionAnimation = Tween<double>(begin: -1.0, end: 0.0).animate(
      CurvedAnimation(
        parent: _controller,
        curve: const Interval(
          0.0,
          0.2,
          curve: Curves.easeOut,
        ), // Berjalan di 0% - 20% durasi
      ),
    );

    // --- Animasi 2: Paw muncul dan Scale Up (500ms - 1500ms) ---
    _pawScaleAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(
        parent: _controller,
        curve: const Interval(
          0.2,
          0.5,
          curve: Curves.bounceOut,
        ), // Berjalan di 20% - 50% durasi
      ),
    );

    // --- Animasi 3: Paw bergeser ke kiri dan Teks muncul (1500ms - 2500ms) ---
    // Paw bergeser dari posisi tengah (0,0) ke sedikit kiri (misalnya -0.05 pada sumbu X)
    _pawSlideAnimation =
        Tween<Offset>(
          begin: const Offset(0.0, 0.0), // Awal di tengah
          end: const Offset(-0.05, 0.0), // Bergeser ke kiri
        ).animate(
          CurvedAnimation(
            parent: _controller,
            curve: const Interval(
              0.5,
              0.83,
              curve: Curves.easeOut,
            ), // Berjalan di 50% - 83% durasi
          ),
        );

    // Teks muncul (fade in) selama pergeseran paw
    _textOpacityAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(
        parent: _controller,
        curve: const Interval(
          0.6,
          1.0,
          curve: Curves.easeIn,
        ), // Mulai muncul agak lambat
      ),
    );

    _controller.forward(); // Mulai animasi

    // Navigasi ke Onboarding Screen setelah animasi selesai
    _controller.addStatusListener((status) {
      if (status == AnimationStatus.completed) {
        Future.delayed(const Duration(milliseconds: 500), () {
          if (mounted) {
            Navigator.of(context).pushReplacement(
              MaterialPageRoute(builder: (context) => const OnboardingScreen()),
            );
          }
        });
      }
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // Menggunakan LayoutBuilder untuk mendapatkan ukuran maksimum yang fleksibel
    return Scaffold(
      backgroundColor: kBackgroundColor,
      body: Stack(
        alignment: Alignment.center,
        children: [
          // 1. Oval Animasi (Hanya Muncul di Awal)
          AnimatedBuilder(
            animation: _ovalPositionAnimation,
            builder: (context, child) {
              // Menghitung posisi Y relatif di bagian bawah layar
              final maxY = MediaQuery.of(context).size.height * 0.2;
              final currentY = _ovalPositionAnimation.value * maxY;

              // Mengatur Opacity agar hilang setelah animasi oval selesai
              double opacity = 1.0;
              if (_controller.value > 0.2) {
                // Fade out cepat setelah 20% durasi
                opacity = 1.0 - ((_controller.value - 0.2) / 0.1);
                if (opacity < 0.0) opacity = 0.0;
              }

              return Positioned(
                bottom: maxY - currentY,
                child: Opacity(
                  opacity: opacity,
                  child: Container(
                    width: 150,
                    height: 30,
                    decoration: BoxDecoration(
                      color: kPrimaryColor,
                      borderRadius: BorderRadius.circular(15),
                    ),
                  ),
                ),
              );
            },
          ),

          // 2. Paw Print dan Teks Animasi
          Center(
            child: AnimatedBuilder(
              animation: _controller,
              builder: (context, child) {
                // Terapkan pergeseran setelah paw muncul
                final offset = _pawSlideAnimation.value;
                return Transform.translate(
                  offset: Offset(
                    offset.dx * MediaQuery.of(context).size.width,
                    offset.dy,
                  ),
                  child: Transform.scale(
                    // Terapkan skala (muncul)
                    scale: _pawScaleAnimation.value,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        // Ikon Paw Print
                        Icon(
                          kPawIcon, // Placeholder untuk gambar Paw Print
                          size: 60,
                          color: kPrimaryColor,
                        ),

                        // Teks "PawKet" (Fade In)
                        const SizedBox(width: 10),
                        FadeTransition(
                          opacity: _textOpacityAnimation,
                          child: const Text(
                            'PawKet',
                            style: TextStyle(
                              fontSize: 32,
                              fontWeight: FontWeight.w900,
                              color: kDarkText,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

// -----------------------------------------------------------
// 2. PLACEHOLDER ONBOARDING SCREEN (untuk navigasi)
// -----------------------------------------------------------

// Ini adalah kelas placeholder untuk Onboarding Screen yang sebelumnya Anda miliki,
// agar navigasi dari Splash Screen dapat berfungsi.
class PlaceholderOnboardingScreen extends StatelessWidget {
  const PlaceholderOnboardingScreen({super.key});

  // Widget untuk membuat indikator dot (pagination)
  Widget _buildDot(bool isActive) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 150),
      margin: const EdgeInsets.symmetric(horizontal: 4.0),
      height: 8.0,
      width: isActive ? 24.0 : 8.0,
      decoration: BoxDecoration(
        color: isActive ? kPrimaryColor : kPrimaryColor.withOpacity(0.3),
        borderRadius: BorderRadius.circular(4),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return Scaffold(
      backgroundColor: kBackgroundColor,
      body: Stack(
        children: [
          // 1. LATAR BELAKANG ATAS (Simulasi Paw Print Besar dan Ilustrasi)
          Positioned(
            top: 0,
            left: 0,
            right: 0,
            child: Container(
              height: size.height * 0.55,
              decoration: const BoxDecoration(
                color: kAccentYellow,
                borderRadius: BorderRadius.only(
                  bottomLeft: Radius.circular(100),
                  bottomRight: Radius.circular(100),
                ),
              ),
            ),
          ),

          // Dekorasi Paw (Simulasi bentuk awan/paw putih transparan)
          Positioned(
            top: size.height * 0.1,
            left: -size.width * 0.2,
            child: Container(
              width: size.width * 0.7,
              height: size.width * 0.7,
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.3),
                shape: BoxShape.circle,
              ),
            ),
          ),
          Positioned(
            top: size.height * 0.1,
            right: -size.width * 0.2,
            child: Container(
              width: size.width * 0.7,
              height: size.width * 0.7,
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.3),
                shape: BoxShape.circle,
              ),
            ),
          ),

          // Area Ilustrasi (Placeholder)
          Positioned(
            top: size.height * 0.1,
            left: 0,
            right: 0,
            child: Center(
              child: Container(
                width: size.width * 0.8,
                height: size.height * 0.4,
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.9),
                  borderRadius: BorderRadius.circular(20),
                  boxShadow: const [
                    BoxShadow(
                      color: Colors.black12,
                      blurRadius: 15,
                      offset: Offset(0, 5),
                    ),
                  ],
                ),
                alignment: Alignment.center,
                child: const Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      'Onboarding Screen',
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                    Icon(
                      Icons.accessibility_new_rounded,
                      size: 80,
                      color: kPrimaryColor,
                    ),
                    Icon(Icons.pets, size: 50, color: kAccentYellow),
                  ],
                ),
              ),
            ),
          ),

          // 2. TOMBOL 'LEWATI' DI KANAN ATAS
          Positioned(
            top: size.height * 0.05,
            right: 20,
            child: InkWell(
              onTap: () {
                print('Lewati ditekan');
              },
              child: const Padding(
                padding: EdgeInsets.all(8.0),
                child: Text(
                  'lewati',
                  style: TextStyle(
                    color: kDarkText,
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ),
          ),

          // 3. KONTEN BAWAH (Teks, Indikator, Tombol)
          Positioned(
            bottom: size.height * 0.05,
            left: 0,
            right: 0,
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 30.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                mainAxisSize: MainAxisSize.min,
                children: [
                  // --- JUDUL ---
                  RichText(
                    textAlign: TextAlign.center,
                    text: TextSpan(
                      style: const TextStyle(
                        fontSize: 26,
                        fontWeight: FontWeight.w800,
                        height: 1.2,
                        color: kDarkText,
                      ),
                      children: <TextSpan>[
                        const TextSpan(text: 'CARI KEBUTUHAN\n'),
                        TextSpan(
                          text: 'ANABULMU',
                          style: TextStyle(color: kPrimaryColor),
                        ),
                        const TextSpan(text: ' DENGAN MUDAH'),
                      ],
                    ),
                  ),
                  const SizedBox(height: 20),

                  // --- DESKRIPSI ---
                  const Text(
                    'Bergabunglah dengan kami dan temukan kebutuhan hewan peliharaan terbaik di PawKet',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 14,
                      color: kDarkText,
                      height: 1.5,
                    ),
                  ),
                  const SizedBox(height: 40),

                  // --- DOT INDICATOR (Pagination) ---
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      _buildDot(true), // Halaman saat ini
                      const SizedBox(width: 8),
                      _buildDot(false),
                      const SizedBox(width: 8),
                      _buildDot(false),
                    ],
                  ),
                  const SizedBox(height: 40),

                  // --- TOMBOL 'SELANJUTNYA' ---
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: () {
                        print('Selanjutnya ditekan');
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: kPrimaryColor,
                        padding: const EdgeInsets.symmetric(vertical: 16),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(30),
                        ),
                        elevation: 5,
                        shadowColor: kPrimaryColor.withOpacity(0.5),
                      ),
                      child: const Text(
                        'SELANJUTNYA',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                          letterSpacing: 1.0,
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
