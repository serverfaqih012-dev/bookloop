import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:bookloop/controllers/book_controller.dart';
import 'package:bookloop/screens/home_screen.dart';
import 'package:bookloop/screens/history_screen.dart';
import 'package:bookloop/screens/profile_screen.dart';

class MainScreen extends StatelessWidget {
  MainScreen({super.key});

  final BookController _controller = Get.put(BookController());

  final List<Widget> _pages = [
    HomeScreen(),
    HistoryScreen(),
    ProfileScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Obx(
      () => Scaffold(
        body: IndexedStack(
          index: _controller.selectedIndex.value,
          children: _pages,
        ),
        bottomNavigationBar: Container(
          decoration: BoxDecoration(
            color: Colors.white,
            boxShadow: [
              BoxShadow(
                color: const Color(0xFF8B6B4D).withValues(alpha: 0.08),
                blurRadius: 20,
                offset: const Offset(0, -4),
              ),
            ],
          ),
          child: SafeArea(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(20),
                child: BottomNavigationBar(
                  currentIndex: _controller.selectedIndex.value,
                  onTap: _controller.changeTab,
                  backgroundColor: const Color(0xFFFEFAF3),
                  selectedItemColor: const Color(0xFFC49A6C),
                  unselectedItemColor:
                      const Color(0xFF8B6B4D).withValues(alpha: 0.4),
                  selectedFontSize: 12,
                  unselectedFontSize: 12,
                  type: BottomNavigationBarType.fixed,
                  elevation: 0,
                  selectedLabelStyle: const TextStyle(
                    fontWeight: FontWeight.w600,
                  ),
                  items: const [
                    BottomNavigationBarItem(
                      icon: Icon(Icons.explore_outlined),
                      activeIcon: Icon(Icons.explore_rounded),
                      label: 'Jelajahi',
                    ),
                    BottomNavigationBarItem(
                      icon: Icon(Icons.store_outlined),
                      activeIcon: Icon(Icons.store_rounded),
                      label: 'Iklan Saya',
                    ),
                    BottomNavigationBarItem(
                      icon: Icon(Icons.person_outline_rounded),
                      activeIcon: Icon(Icons.person_rounded),
                      label: 'Profil',
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
