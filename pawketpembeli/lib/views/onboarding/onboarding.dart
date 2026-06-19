import 'package:flutter/material.dart';
import 'package:pawketpembeli/views/login/login.dart';
import 'onboarding1.dart';
import 'onboarding2.dart';
import 'onboarding3.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final PageController _controller = PageController();
  int _pageIndex = 0;

  final List<Widget> _pages = const [
    OnboardingPage2(),
    OnboardingPage1(),
    OnboardingPage3(),
  ];

  void _goToPage(int index) {
    _controller.animateToPage(
      index,
      duration: const Duration(milliseconds: 350),
      curve: Curves.easeInOut,
    );
  }

  void _nextPage() {
    if (_pageIndex < _pages.length - 1) {
      _goToPage(_pageIndex + 1);
    } else {
      // 👉 Ketika tombol LOGIN ditekan
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => const LoginPembeliPage()),
      );
    }
  }

  void _skip() {
    _goToPage(_pages.length - 1);
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        backgroundColor: Colors.white,
        body: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
          child: Column(
            children: [
              // Tombol atas (back & lewati)
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  IconButton(
                    onPressed: _pageIndex > 0
                        ? () => _goToPage(_pageIndex - 1)
                        : null,
                    icon: const Icon(
                      Icons.arrow_back_ios,
                      color: Colors.black54,
                    ),
                  ),
                  if (_pageIndex < _pages.length - 1)
                    GestureDetector(
                      onTap: _skip,
                      child: const Text(
                        'lewati',
                        style: TextStyle(fontSize: 14, color: Colors.black54),
                      ),
                    )
                  else
                    const SizedBox(width: 48),
                ],
              ),

              // PageView
              Expanded(
                child: PageView.builder(
                  controller: _controller,
                  onPageChanged: (i) => setState(() => _pageIndex = i),
                  itemCount: _pages.length,
                  itemBuilder: (_, i) => _pages[i],
                ),
              ),

              // Tombol bawah
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: _nextPage,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF4F7DFB),
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(30),
                    ),
                  ),
                  child: Text(
                    _pageIndex == _pages.length - 1 ? 'LOGIN' : 'SELANJUTNYA',
                    style: const TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 14),

              // Indicator
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: List.generate(
                  _pages.length,
                  (i) => AnimatedContainer(
                    duration: const Duration(milliseconds: 250),
                    margin: const EdgeInsets.symmetric(horizontal: 5),
                    width: _pageIndex == i ? 24 : 8,
                    height: 8,
                    decoration: BoxDecoration(
                      color: _pageIndex == i
                          ? const Color(0xFFF3C84B)
                          : const Color(0xFFF3C84B).withOpacity(0.6),
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
