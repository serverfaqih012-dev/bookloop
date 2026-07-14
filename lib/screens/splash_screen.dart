import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:bookloop/screens/login_screen.dart';

class SplashScreen extends StatelessWidget {
  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context) {
    Future.delayed(const Duration(seconds: 2), () {
      Get.offAll(() => LoginScreen());
    });
    return const Scaffold(
      backgroundColor: Color(0xFFFEFAF3),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.auto_stories_rounded,
              size: 80,
              color: Color(0xFFC49A6C),
            ),
            SizedBox(height: 24),
            Text(
              'BookLoop',
              style: TextStyle(
                fontSize: 36,
                fontWeight: FontWeight.w700,
                color: Color(0xFF4A3728),
                letterSpacing: 1.5,
              ),
            ),
            SizedBox(height: 8),
            Text(
              'Preloved Buku Nusantara',
              style: TextStyle(
                fontSize: 14,
                color: Color(0xFF8B6B4D),
                letterSpacing: 3,
              ),
            ),
            SizedBox(height: 48),
            SizedBox(
              width: 24,
              height: 24,
              child: CircularProgressIndicator(
                strokeWidth: 2.5,
                valueColor: AlwaysStoppedAnimation<Color>(
                  Color(0xFFC49A6C),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
