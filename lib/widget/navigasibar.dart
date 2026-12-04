import 'package:flutter/material.dart';
import 'package:flutterprofile/pages/favoritepage.dart';
import 'package:flutterprofile/pages/homepage.dart';
import 'package:flutterprofile/pages/profilepage.dart';
import 'package:flutterprofile/pages/chatpage.dart';
import 'package:flutterprofile/pages/smoothsortpage.dart';

class Navigasibar extends StatelessWidget {
  final int selectedIndex;

  const Navigasibar({super.key, required this.selectedIndex});

  static const List<Widget> _pages = [
    Homepage(),
    Chatpage(),
    Favoritepage(),
    SmoothSortPage(),
    Profilepage(),
  ];

  void onItemTapped(BuildContext context, int index) {
    if (index == selectedIndex) return;

    Navigator.pushReplacement(
      context,
      PageRouteBuilder(
        pageBuilder: (_, __, ___) => _pages[index],
        transitionDuration: const Duration(milliseconds: 250),
        transitionsBuilder: (_, animation, __, child) =>
            FadeTransition(opacity: animation, child: child),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: ClipRRect(
        borderRadius: BorderRadius.only(topLeft: Radius.circular(18), topRight: Radius.circular(18)),
        child: BottomNavigationBar(
          selectedItemColor: Colors.white,
          unselectedItemColor: Colors.white70,
          type: BottomNavigationBarType.fixed,
          iconSize: 28,
          currentIndex: selectedIndex,
          onTap: (index) => onItemTapped(context, index),
          showSelectedLabels: false,
          showUnselectedLabels: false,
          backgroundColor: Colors.blue.shade500,
          items: const [
            BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'
            ),
            BottomNavigationBarItem(icon: Icon(Icons.chat), label: 'Chat'
            ),
            BottomNavigationBarItem(icon: Icon(Icons.favorite), label: 'Favorite'
            ),
            BottomNavigationBarItem(icon: Icon(Icons.add_chart), label: 'UTS'
            ),
            BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Account'
            ),
          ],
        ),
      ),
    );
  }
}