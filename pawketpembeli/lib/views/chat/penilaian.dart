import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class Penilaian extends StatefulWidget {
  const Penilaian({super.key});

  @override
  State<Penilaian> createState() => _PenilaianState();
}

class _PenilaianState extends State<Penilaian>
    with SingleTickerProviderStateMixin {
  double rating1 = 0;
  double rating2 = 0;
  bool showPopup = false;
  bool isSubmitted = false;

  late AnimationController _controller;
  late Animation<double> _fadeAnimation;

  final TextEditingController ulasanController = TextEditingController();
  final FocusNode ulasanFocusNode = FocusNode();

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 500),
    );
    _fadeAnimation = CurvedAnimation(
      parent: _controller,
      curve: Curves.easeInOut,
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    ulasanController.dispose();
    ulasanFocusNode.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    SystemChrome.setEnabledSystemUIMode(SystemUiMode.manual, overlays: []);

    final Color buttonColor = isSubmitted
        ? const Color(0xffD9D9D9)
        : const Color(0xff70E1D1);

    return Scaffold(
      backgroundColor: const Color(0xffF5EFE6),
      body: Stack(
        children: [
          // 🌊 Wave biru atas (remang lembut)
          Positioned(
            top: 0,
            left: 0,
            right: 170,
            child: Opacity(
              opacity: 0.45, // 🌙 efek remang
              child: Image.asset(
                'assets/images/wavebiru.png',
                fit: BoxFit.fitWidth,
                height: 180,
              ),
            ),
          ),

          // 💬 Konten utama
          SafeArea(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 18),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // 🔹 HEADER
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 15,
                      vertical: 14,
                    ),
                    decoration: BoxDecoration(
                      color: const Color(0xffFFF9F4),
                      borderRadius: BorderRadius.circular(15),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.1),
                          blurRadius: 5,
                          offset: const Offset(0, 3),
                        ),
                      ],
                    ),
                    child: Row(
                      children: [
                        GestureDetector(
                          onTap: () => Navigator.pop(context),
                          child: Container(
                            decoration: const BoxDecoration(
                              color: Color(0xffFFEEAC),
                              shape: BoxShape.circle,
                            ),
                            padding: const EdgeInsets.all(8),
                            child: const Icon(
                              Icons.arrow_back_ios,
                              color: Colors.black,
                              size: 18,
                            ),
                          ),
                        ),
                        const SizedBox(width: 10),
                        Text(
                          "Beri Penilaian",
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 20,
                            color: Colors.black,
                          ),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 25),

                  // 🔹 CARD PENILAIAN
                  Container(
                    width: double.infinity,
                    decoration: BoxDecoration(
                      color: const Color(0xffE8F8F6),
                      borderRadius: BorderRadius.circular(15),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.1),
                          blurRadius: 6,
                          offset: const Offset(0, 3),
                        ),
                      ],
                    ),
                    padding: const EdgeInsets.all(15),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _buildProductCard(
                          "assets/images/kitten.png",
                          "Susu Kucing 20gr Growssy Milk Kitten Cat 20 gram Baby Milk per 1 Sachet",
                          rating1,
                          (value) => setState(() => rating1 = value),
                        ),
                        const SizedBox(height: 15),
                        _buildProductCard(
                          "assets/images/tempat_makan.png",
                          "Mangkok Keramik Anabul Makan Minum Anjing Kucing Ceramic Bowl",
                          rating2,
                          (value) => setState(() => rating2 = value),
                        ),
                        const SizedBox(height: 20),

                        // Tambahkan Foto dan Video
                        Text(
                          "Tambahkan Foto dan Video",
                          style: TextStyle(
                            fontWeight: FontWeight.w600,
                            fontSize: 13,
                            color: Colors.black87,
                          ),
                        ),
                        const SizedBox(height: 8),
                        _buildUploadButton("Foto", Icons.photo_camera_outlined),
                        const SizedBox(height: 10),
                        _buildUploadButton("Video", Icons.videocam_outlined),
                        const SizedBox(height: 20),

                        // Ulasan
                        Text(
                          "Tulis ulasan minimal 10 karakter",
                          style: TextStyle(
                            fontWeight: FontWeight.w600,
                            fontSize: 13,
                            color: Colors.black87,
                          ),
                        ),
                        const SizedBox(height: 6),
                        Container(
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(10),
                            border: Border.all(color: Colors.black12),
                          ),
                          padding: const EdgeInsets.symmetric(horizontal: 10),
                          child: TextField(
                            focusNode: ulasanFocusNode,
                            controller: ulasanController,
                            maxLines: 6,
                            textInputAction: TextInputAction.newline,
                            keyboardType: TextInputType.multiline,
                            style: TextStyle(
                              fontSize: 13,
                              color: Colors.black87,
                            ),
                            decoration: InputDecoration(
                              border: InputBorder.none,
                              hintText: "Ketik ulasan kamu di sini...",
                              hintStyle: TextStyle(
                                color: Colors.grey.shade600,
                                fontSize: 13,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 25),

                  // 🔘 TOMBOL KIRIM
                  Center(
                    child: GestureDetector(
                      onTap: () async {
                        setState(() {
                          showPopup = true;
                        });
                        _controller.forward(from: 0);

                        await Future.delayed(const Duration(seconds: 2));
                        if (mounted) {
                          setState(() {
                            showPopup = false;
                            isSubmitted = true;
                          });
                        }
                      },
                      child: AnimatedContainer(
                        duration: const Duration(milliseconds: 400),
                        width: double.infinity,
                        height: 45,
                        decoration: BoxDecoration(
                          color: buttonColor,
                          borderRadius: BorderRadius.circular(8),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.1),
                              blurRadius: 3,
                              offset: const Offset(0, 2),
                            ),
                          ],
                        ),
                        alignment: Alignment.center,
                        child: Text(
                          isSubmitted ? "TERKIRIM" : "KIRIM",
                          style: TextStyle(
                            color: Colors.black87,
                            fontWeight: FontWeight.w600,
                            fontSize: 14,
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),

          // ✨ POPUP ULASAN TERKIRIM
          if (showPopup)
            FadeTransition(
              opacity: _fadeAnimation,
              child: Center(
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 25,
                    vertical: 16,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(12),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.3),
                        blurRadius: 10,
                        offset: const Offset(0, 3),
                      ),
                    ],
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Icon(
                        Icons.check_circle,
                        color: Colors.green,
                        size: 22,
                      ),
                      const SizedBox(width: 8),
                      Text(
                        "Ulasan Terkirim!",
                        style: TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }

  // 📸 Tombol Upload Foto/Video
  Widget _buildUploadButton(String label, IconData icon) {
    return Container(
      height: 45,
      decoration: BoxDecoration(
        color: const Color(0xffFFF2B5),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: Colors.black26),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, size: 18, color: Colors.black54),
          const SizedBox(width: 5),
          Text(label, style: TextStyle(fontSize: 13)),
        ],
      ),
    );
  }

  // ⭐ Produk + Rating
  Widget _buildProductCard(
    String image,
    String title,
    double rating,
    Function(double) onRate,
  ) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          width: 65,
          height: 65,
          decoration: BoxDecoration(
            color: Colors.grey.shade200,
            borderRadius: BorderRadius.circular(8),
            image: DecorationImage(image: AssetImage(image), fit: BoxFit.cover),
          ),
        ),
        const SizedBox(width: 10),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: TextStyle(
                  fontSize: 13,
                  color: Colors.black87,
                  height: 1.3,
                ),
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
              const SizedBox(height: 8),
              Row(
                children: List.generate(5, (index) {
                  return GestureDetector(
                    onTap: () => onRate(index + 1.0),
                    child: Icon(
                      Icons.star,
                      color: index < rating
                          ? Colors.amber
                          : Colors.grey.shade400,
                      size: 22,
                    ),
                  );
                }),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
