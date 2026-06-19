import 'package:flutter/material.dart';
import 'package:flutter_application_1/views/laporan/notifikasi.dart';
import 'package:flutter_application_1/views/login/chat.dart';
import 'package:flutter_application_1/views/login/dashboard.dart';
import 'package:flutter_application_1/views/login/profil.dart';

class BottomNavBar extends StatelessWidget {
  final int currentIndex;

  const BottomNavBar({super.key, required this.currentIndex});

  void _onItemTapped(BuildContext context, int index) {
    if (index == currentIndex) return; // jangan reload halaman yang sama

    Widget page;
    switch (index) {
      case 0:
        page = const SellerDashboard();
        break;
      case 1:
        page = const Chat();
        break;
      case 2:
        page = const NotificationScreen();
        break;
      case 3:
        page = const ProfilePage();
        break;
      default:
        page = const SellerDashboard();
    }

    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (context) => page),
    );
  }

  @override
  Widget build(BuildContext context) {
    return BottomNavigationBar(
      type: BottomNavigationBarType.fixed,
      currentIndex: currentIndex,
      selectedItemColor: const Color.fromARGB(255, 133, 227, 232),
      unselectedItemColor: const Color.fromARGB(255, 17, 2, 2),
      onTap: (index) => _onItemTapped(context, index),
      items: const [
        BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
        BottomNavigationBarItem(icon: Icon(Icons.chat), label: 'Chat'),
        BottomNavigationBarItem(
          icon: Icon(Icons.notifications),
          label: 'Notifikasi',
        ),
        BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profil'),
      ],
    );
  }
}
