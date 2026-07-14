import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:bookloop/screens/splash_screen.dart';

void main() async {
  await GetStorage.init();
  runApp(const BookLoopApp());
}

class BookLoopApp extends StatelessWidget {
  const BookLoopApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      title: 'BookLoop',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        fontFamily: 'Roboto',
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFFC49A6C),
          primary: const Color(0xFFC49A6C),
          secondary: const Color(0xFFE8C6A0),
          surface: const Color(0xFFFEFAF3),
          brightness: Brightness.light,
        ),
        scaffoldBackgroundColor: const Color(0xFFFEFAF3),
        appBarTheme: const AppBarTheme(
          backgroundColor: Color(0xFFFEFAF3),
          foregroundColor: Color(0xFF4A3728),
          elevation: 0,
          centerTitle: false,
        ),
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            elevation: 0,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(14),
            ),
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
          ),
        ),
        inputDecorationTheme: InputDecorationTheme(
          filled: true,
          fillColor: Colors.white,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(14),
            borderSide: BorderSide.none,
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(14),
            borderSide: const BorderSide(
              color: Color(0xFFC49A6C),
              width: 1.5,
            ),
          ),
          errorBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(14),
            borderSide: const BorderSide(
              color: Color(0xFFE57373),
              width: 1,
            ),
          ),
          labelStyle: const TextStyle(
            color: Color(0xFF8B6B4D),
            fontSize: 14,
          ),
          hintStyle: TextStyle(
            color: const Color(0xFF8B6B4D).withValues(alpha: 0.3),
            fontSize: 14,
          ),
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 16,
            vertical: 16,
          ),
        ),
      ),
      home: const SplashScreen(),
    );
  }
}
