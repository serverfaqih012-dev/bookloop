import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:bookloop/screens/main_screen.dart';

class LoginScreen extends StatelessWidget {
  LoginScreen({super.key});

  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  final RxBool _isPasswordHidden = true.obs;
  final RxBool _isLoading = false.obs;

  final RegExp _emailRegExp = RegExp(
    r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$',
  );

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFEFAF3),
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 32),
            child: Form(
              key: _formKey,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Container(
                    width: 100,
                    height: 100,
                    decoration: BoxDecoration(
                      color: const Color(0xFFE8C6A0),
                      borderRadius: BorderRadius.circular(28),
                      boxShadow: [
                        BoxShadow(
                          color: const Color(0xFF8B6B4D).withValues(alpha: 0.15),
                          blurRadius: 20,
                          offset: const Offset(0, 8),
                        ),
                      ],
                    ),
                    child: const Icon(
                      Icons.auto_stories_rounded,
                      size: 50,
                      color: Color(0xFF4A3728),
                    ),
                  ),
                  const SizedBox(height: 28),
                  const Text(
                    'BookLoop',
                    style: TextStyle(
                      fontSize: 32,
                      fontWeight: FontWeight.w700,
                      color: Color(0xFF4A3728),
                      letterSpacing: 1.2,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    'Preloved Buku Nusantara',
                    style: TextStyle(
                      fontSize: 14,
                      color: const Color(0xFF8B6B4D).withValues(alpha: 0.7),
                      letterSpacing: 3,
                    ),
                  ),
                  const SizedBox(height: 48),
                  Container(
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(16),
                      boxShadow: [
                        BoxShadow(
                          color: const Color(0xFF8B6B4D).withValues(alpha: 0.08),
                          blurRadius: 24,
                          offset: const Offset(0, 6),
                        ),
                      ],
                    ),
                    padding: const EdgeInsets.all(24),
                    child: Column(
                      children: [
                        TextFormField(
                          controller: _emailController,
                          keyboardType: TextInputType.emailAddress,
                          style: const TextStyle(
                            color: Color(0xFF4A3728),
                            fontSize: 15,
                          ),
                          decoration: InputDecoration(
                            labelText: 'Email',
                            hintText: 'Masukkan email kamu',
                            prefixIcon: Icon(
                              Icons.email_outlined,
                              color: const Color(0xFF8B6B4D).withValues(alpha: 0.5),
                            ),
                            filled: true,
                            fillColor: const Color(0xFFFEFAF3),
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(12),
                              borderSide: BorderSide.none,
                            ),
                            focusedBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(12),
                              borderSide: const BorderSide(
                                color: Color(0xFFC49A6C),
                                width: 1.5,
                              ),
                            ),
                            errorBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(12),
                              borderSide: const BorderSide(
                                color: Color(0xFFE57373),
                                width: 1,
                              ),
                            ),
                            labelStyle: TextStyle(
                              color: const Color(0xFF8B6B4D).withValues(alpha: 0.6),
                              fontSize: 14,
                            ),
                          ),
                          validator: (value) {
                            if (value == null || value.isEmpty) {
                              return 'Email tidak boleh kosong';
                            }
                            if (!_emailRegExp.hasMatch(value)) {
                              return 'Format email tidak valid';
                            }
                            return null;
                          },
                        ),
                        const SizedBox(height: 18),
                        Obx(
                          () => TextFormField(
                            controller: _passwordController,
                            obscureText: _isPasswordHidden.value,
                            style: const TextStyle(
                              color: Color(0xFF4A3728),
                              fontSize: 15,
                            ),
                            decoration: InputDecoration(
                              labelText: 'Password',
                              hintText: 'Masukkan password kamu',
                              prefixIcon: Icon(
                                Icons.lock_outline_rounded,
                                color: const Color(0xFF8B6B4D)
                                    .withValues(alpha: 0.5),
                              ),
                              suffixIcon: IconButton(
                                icon: Icon(
                                  _isPasswordHidden.value
                                      ? Icons.visibility_off_rounded
                                      : Icons.visibility_rounded,
                                  color: const Color(0xFF8B6B4D)
                                      .withValues(alpha: 0.5),
                                ),
                                onPressed: () {
                                  _isPasswordHidden.toggle();
                                },
                              ),
                              filled: true,
                              fillColor: const Color(0xFFFEFAF3),
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(12),
                                borderSide: BorderSide.none,
                              ),
                              focusedBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(12),
                                borderSide: const BorderSide(
                                  color: Color(0xFFC49A6C),
                                  width: 1.5,
                                ),
                              ),
                              errorBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(12),
                                borderSide: const BorderSide(
                                  color: Color(0xFFE57373),
                                  width: 1,
                                ),
                              ),
                              labelStyle: TextStyle(
                                color: const Color(0xFF8B6B4D)
                                    .withValues(alpha: 0.6),
                                fontSize: 14,
                              ),
                            ),
                            validator: (value) {
                              if (value == null || value.isEmpty) {
                                return 'Password tidak boleh kosong';
                              }
                              if (value.length < 6) {
                                return 'Password minimal 6 karakter';
                              }
                              return null;
                            },
                          ),
                        ),
                        const SizedBox(height: 24),
                        Obx(
                          () => SizedBox(
                            width: double.infinity,
                            height: 52,
                            child: ElevatedButton(
                              onPressed: _isLoading.value
                                  ? null
                                  : () {
                                      if (_formKey.currentState!.validate()) {
                                        _isLoading.value = true;
                                        Future.delayed(
                                          const Duration(seconds: 1),
                                          () {
                                            _isLoading.value = false;
                                            Get.snackbar(
                                              'Berhasil Masuk',
                                              'Selamat datang di BookLoop!',
                                              backgroundColor:
                                                  const Color(0xFFE8F5E9),
                                              colorText:
                                                  const Color(0xFF4CAF50),
                                              snackPosition:
                                                  SnackPosition.TOP,
                                              borderRadius: 14,
                                              margin: const EdgeInsets.all(16),
                                              duration:
                                                  const Duration(seconds: 2),
                                            );
                                            Get.offAll(() => MainScreen());
                                          },
                                        );
                                      }
                                    },
                              style: ElevatedButton.styleFrom(
                                backgroundColor: const Color(0xFFC49A6C),
                                foregroundColor: Colors.white,
                                elevation: 0,
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(14),
                                ),
                                shadowColor:
                                    const Color(0xFF8B6B4D).withValues(alpha: 0.3),
                              ),
                              child: _isLoading.value
                                  ? const SizedBox(
                                      width: 22,
                                      height: 22,
                                      child: CircularProgressIndicator(
                                        strokeWidth: 2.5,
                                        valueColor: AlwaysStoppedAnimation<Color>(
                                          Colors.white,
                                        ),
                                      ),
                                    )
                                  : const Text(
                                      'Masuk',
                                      style: TextStyle(
                                        fontSize: 16,
                                        fontWeight: FontWeight.w600,
                                        letterSpacing: 0.5,
                                      ),
                                    ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
