import 'dart:io';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:bookloop/controllers/book_controller.dart';
import 'package:bookloop/screens/login_screen.dart';

class ProfileScreen extends StatelessWidget {
  ProfileScreen({super.key});

  final BookController _controller = Get.find();
  final ImagePicker _picker = ImagePicker();
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _phoneController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFEFAF3),
      appBar: AppBar(
        backgroundColor: const Color(0xFFFEFAF3),
        elevation: 0,
        scrolledUnderElevation: 0.5,
        toolbarHeight: 80,
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Profil Akun',
              style: TextStyle(
                fontSize: 26,
                fontWeight: FontWeight.w700,
                color: Color(0xFF4A3728),
              ),
            ),
            Text(
              'Kelola identitas kamu di BookLoop',
              style: TextStyle(
                fontSize: 13,
                color: const Color(0xFF8B6B4D).withValues(alpha: 0.6),
              ),
            ),
          ],
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            const SizedBox(height: 12),
            Obx(
              () => GestureDetector(
                onTap: () => _pickProfileImage(),
                child: Stack(
                  children: [
                    Container(
                      width: 120,
                      height: 120,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        boxShadow: [
                          BoxShadow(
                            color: const Color(0xFF8B6B4D)
                                .withValues(alpha: 0.15),
                            blurRadius: 20,
                            offset: const Offset(0, 8),
                          ),
                        ],
                      ),
                      child: CircleAvatar(
                        radius: 60,
                        backgroundColor: const Color(0xFFF5EDE1),
                        backgroundImage: _controller.profileImagePath.isNotEmpty
                            ? FileImage(
                                File(_controller.profileImagePath.value))
                            : null,
                        child: _controller.profileImagePath.isEmpty
                            ? Icon(
                                Icons.person_rounded,
                                size: 52,
                                color: const Color(0xFF8B6B4D)
                                    .withValues(alpha: 0.35),
                              )
                            : null,
                      ),
                    ),
                    Positioned(
                      bottom: 4,
                      right: 4,
                      child: Container(
                        width: 34,
                        height: 34,
                        decoration: BoxDecoration(
                          color: const Color(0xFFC49A6C),
                          shape: BoxShape.circle,
                          border: Border.all(
                            color: Colors.white,
                            width: 2.5,
                          ),
                        ),
                        child: const Icon(
                          Icons.camera_alt_rounded,
                          size: 17,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 32),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(20),
                boxShadow: [
                  BoxShadow(
                    color: const Color(0xFF8B6B4D).withValues(alpha: 0.06),
                    blurRadius: 20,
                    offset: const Offset(0, 6),
                  ),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Nama Pengguna',
                    style: TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w500,
                      color: const Color(0xFF8B6B4D).withValues(alpha: 0.7),
                    ),
                  ),
                  const SizedBox(height: 8),
                  Obx(
                    () => TextField(
                      controller: _nameController
                        ..text = _controller.profileName.value,
                      style: const TextStyle(
                        color: Color(0xFF4A3728),
                        fontSize: 16,
                        fontWeight: FontWeight.w500,
                      ),
                      decoration: InputDecoration(
                        hintText: 'Masukkan nama kamu',
                        filled: true,
                        fillColor: const Color(0xFFFEFAF3),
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
                        hintStyle: TextStyle(
                          color: const Color(0xFF8B6B4D)
                              .withValues(alpha: 0.25),
                          fontSize: 15,
                        ),
                      ),
                      onChanged: (value) {
                        _controller.updateProfileName(value);
                      },
                    ),
                  ),
                  const SizedBox(height: 20),
                  Text(
                    'Nomor WhatsApp',
                    style: TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w500,
                      color: const Color(0xFF8B6B4D).withValues(alpha: 0.7),
                    ),
                  ),
                  const SizedBox(height: 8),
                  Obx(
                    () => TextField(
                      controller: _phoneController
                        ..text = _controller.profilePhone.value,
                      keyboardType: TextInputType.phone,
                      style: const TextStyle(
                        color: Color(0xFF4A3728),
                        fontSize: 16,
                        fontWeight: FontWeight.w500,
                      ),
                      decoration: InputDecoration(
                        hintText: 'Contoh: 0812-3456-7890',
                        prefixText: '+62 ',
                        prefixStyle: TextStyle(
                          color: const Color(0xFF4A3728).withValues(alpha: 0.4),
                          fontSize: 16,
                          fontWeight: FontWeight.w500,
                        ),
                        filled: true,
                        fillColor: const Color(0xFFFEFAF3),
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
                        hintStyle: TextStyle(
                          color: const Color(0xFF8B6B4D)
                              .withValues(alpha: 0.25),
                          fontSize: 15,
                        ),
                      ),
                      onChanged: (value) {
                        _controller.updateProfilePhone(value);
                      },
                    ),
                  ),
                  const SizedBox(height: 24),
                  SizedBox(
                    width: double.infinity,
                    height: 50,
                    child: ElevatedButton.icon(
                      onPressed: () {
                        Get.snackbar(
                          'Tersimpan',
                          'Profil berhasil diperbarui',
                          backgroundColor: const Color(0xFFE8F5E9),
                          colorText: const Color(0xFF4CAF50),
                          snackPosition: SnackPosition.TOP,
                          borderRadius: 14,
                          margin: const EdgeInsets.all(16),
                        );
                      },
                      icon: const Icon(Icons.check_circle_outline, size: 20),
                      label: const Text(
                        'Simpan Profil',
                        style: TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFFC49A6C),
                        foregroundColor: Colors.white,
                        elevation: 0,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(14),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(20),
                boxShadow: [
                  BoxShadow(
                    color: const Color(0xFF8B6B4D).withValues(alpha: 0.06),
                    blurRadius: 20,
                    offset: const Offset(0, 6),
                  ),
                ],
              ),
              child: Column(
                children: [
                  Icon(
                    Icons.info_outline_rounded,
                    size: 28,
                    color: const Color(0xFFC49A6C).withValues(alpha: 0.6),
                  ),
                  const SizedBox(height: 10),
                  Text(
                    'BookLoop v1.0',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                      color: const Color(0xFF4A3728).withValues(alpha: 0.7),
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'Preloved Buku Nusantara\nJual & Beli Buku Bekas dengan Aman',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 12,
                      color: const Color(0xFF8B6B4D).withValues(alpha: 0.45),
                      height: 1.5,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),
            SizedBox(
              width: double.infinity,
              height: 50,
              child: OutlinedButton.icon(
                onPressed: () => _confirmLogout(),
                icon: const Icon(Icons.logout_rounded, size: 20),
                label: const Text(
                  'Keluar / Logout',
                  style: TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                style: OutlinedButton.styleFrom(
                  foregroundColor: const Color(0xFFE57373),
                  side: const BorderSide(color: Color(0xFFE57373)),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  void _confirmLogout() {
    Get.dialog(
      Dialog(
        backgroundColor: Colors.white,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
        ),
        child: Padding(
          padding: const EdgeInsets.all(28),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 56,
                height: 56,
                decoration: BoxDecoration(
                  color: const Color(0xFFFEE9E9),
                  borderRadius: BorderRadius.circular(16),
                ),
                child: const Icon(
                  Icons.logout_rounded,
                  size: 28,
                  color: Color(0xFFE57373),
                ),
              ),
              const SizedBox(height: 20),
              const Text(
                'Yakin ingin keluar?',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w600,
                  color: Color(0xFF4A3728),
                ),
              ),
              const SizedBox(height: 8),
              Text(
                'Kamu bisa masuk kembali kapan saja',
                style: TextStyle(
                  fontSize: 13,
                  color: const Color(0xFF8B6B4D).withValues(alpha: 0.6),
                ),
              ),
              const SizedBox(height: 24),
              Row(
                children: [
                  Expanded(
                    child: TextButton(
                      onPressed: () => Get.back(),
                      style: TextButton.styleFrom(
                        padding: const EdgeInsets.symmetric(vertical: 14),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      child: Text(
                        'Batal',
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w500,
                          color: const Color(0xFF8B6B4D)
                              .withValues(alpha: 0.6),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: ElevatedButton(
                      onPressed: () {
                        Get.back();
                        Get.offAll(() => LoginScreen());
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFFE57373),
                        foregroundColor: Colors.white,
                        elevation: 0,
                        padding: const EdgeInsets.symmetric(vertical: 14),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      child: const Text(
                        'Keluar',
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Future<void> _pickProfileImage() async {
    try {
      final XFile? pickedFile = await _picker.pickImage(
        source: ImageSource.camera,
        imageQuality: 80,
        maxWidth: 512,
      );
      if (pickedFile != null) {
        _controller.updateProfileImagePath(pickedFile.path);
      }
    } catch (e) {
      Get.snackbar(
        'Gagal',
        'Tidak dapat mengakses kamera',
        backgroundColor: const Color(0xFFFEE9E9),
        colorText: const Color(0xFFE57373),
        snackPosition: SnackPosition.TOP,
        borderRadius: 14,
        margin: const EdgeInsets.all(16),
      );
    }
  }
}
