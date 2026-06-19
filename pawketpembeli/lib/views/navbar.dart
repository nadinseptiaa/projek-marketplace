import 'package:flutter/material.dart';
import 'package:pawketpembeli/views/chat/chat1.dart';
import 'package:pawketpembeli/views/chat/profile.dart';
import 'package:pawketpembeli/views/login/homepage.dart';
import 'package:pawketpembeli/views/login/notifikasi.dart';

class BottomNavBar extends StatelessWidget {
  final int currentIndex;

  const BottomNavBar({super.key, required this.currentIndex});

  void _onItemTapped(BuildContext context, int index) {
    if (index == currentIndex) return; // jangan reload halaman yang sama

    Widget page;
    switch (index) {
      case 0:
        page = const HomePage();
        break;
      case 1:
        page = const Chat1();
        break;
      case 2:
        page = const NotifikasiPage();
        break;
      case 3:
        page = const Profile();
        break;
      default:
        page = const HomePage();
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
