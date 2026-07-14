import 'dart:io';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';
import 'package:bookloop/controllers/book_controller.dart';
import 'package:bookloop/model/book_models.dart';

class FormScreen extends StatelessWidget {
  FormScreen({super.key});

  final BookController _controller = Get.find();
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _priceController = TextEditingController();
  final TextEditingController _reviewController = TextEditingController();
  final RxString _selectedImagePath = ''.obs;
  final RxString _imagePathFromUrl = ''.obs;
  final RxBool _isSaving = false.obs;

  final ImagePicker _picker = ImagePicker();
  final Rx<File?> _imageFile = Rx<File?>(null);

  final Rx<LatLng> _selectedLocation = const LatLng(-6.243572, 106.999554).obs;

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, _) {
        if (!didPop) {
          _confirmBack();
        }
      },
      child: Scaffold(
        backgroundColor: const Color(0xFFFEFAF3),
        appBar: AppBar(
          backgroundColor: const Color(0xFFFEFAF3),
          elevation: 0,
          scrolledUnderElevation: 0.5,
          leading: IconButton(
            icon: Icon(
              Icons.arrow_back_rounded,
              color: const Color(0xFF4A3728),
            ),
            onPressed: () => _confirmBack(),
          ),
          title: const Text(
            'Tambah Iklan Buku',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w600,
              color: Color(0xFF4A3728),
            ),
          ),
          centerTitle: true,
        ),
        body: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Foto Buku',
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    color: const Color(0xFF4A3728).withValues(alpha: 0.8),
                  ),
                ),
                const SizedBox(height: 10),
                Obx(
                  () => GestureDetector(
                    onTap: () => _pickImage(),
                    child: Container(
                      width: double.infinity,
                      height: 200,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(18),
                        border: Border.all(
                          color: _imageFile.value != null ||
                                  _imagePathFromUrl.isNotEmpty
                              ? const Color(0xFFC49A6C)
                                  .withValues(alpha: 0.3)
                              : const Color(0xFFC49A6C)
                                  .withValues(alpha: 0.15),
                          width: 1.5,
                        ),
                        boxShadow: [
                          BoxShadow(
                            color: const Color(0xFF8B6B4D)
                                .withValues(alpha: 0.04),
                            blurRadius: 10,
                            offset: const Offset(0, 4),
                          ),
                        ],
                      ),
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(17),
                        child: _imageFile.value != null ||
                                _imagePathFromUrl.isNotEmpty
                            ? Stack(
                                fit: StackFit.expand,
                                children: [
                                  _imageFile.value != null
                                      ? Image.file(
                                          _imageFile.value!,
                                          fit: BoxFit.cover,
                                        )
                                      : Image.network(
                                          _imagePathFromUrl.value,
                                          fit: BoxFit.cover,
                                          errorBuilder: (context, error,
                                                  stackTrace) =>
                                              Center(
                                            child: Icon(
                                              Icons.broken_image_outlined,
                                              size: 48,
                                              color:
                                                  const Color(0xFF8B6B4D)
                                                      .withValues(alpha: 0.3),
                                            ),
                                          ),
                                        ),
                                  Positioned(
                                    top: 8,
                                    right: 8,
                                    child: GestureDetector(
                                      onTap: () {
                                        _imageFile.value = null;
                                        _imagePathFromUrl.value = '';
                                        _selectedImagePath.value = '';
                                      },
                                      child: Container(
                                        width: 28,
                                        height: 28,
                                        decoration: BoxDecoration(
                                          color: Colors.black
                                              .withValues(alpha: 0.5),
                                          borderRadius:
                                              BorderRadius.circular(8),
                                        ),
                                        child: const Icon(
                                          Icons.close_rounded,
                                          size: 18,
                                          color: Colors.white,
                                        ),
                                      ),
                                    ),
                                  ),
                                ],
                              )
                            : Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Icon(
                                    Icons.camera_alt_outlined,
                                    size: 48,
                                    color: const Color(0xFFC49A6C)
                                        .withValues(alpha: 0.5),
                                  ),
                                  const SizedBox(height: 10),
                                  Text(
                                    'Ketuk untuk mengambil foto',
                                    style: TextStyle(
                                      fontSize: 13,
                                      color: const Color(0xFF8B6B4D)
                                          .withValues(alpha: 0.5),
                                    ),
                                  ),
                                  const SizedBox(height: 4),
                                  Text(
                                    'Kamera / Galeri / Internet',
                                    style: TextStyle(
                                      fontSize: 11,
                                      color: const Color(0xFF8B6B4D)
                                          .withValues(alpha: 0.3),
                                    ),
                                  ),
                                ],
                              ),
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 24),
                Text(
                  'Judul Buku',
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    color: const Color(0xFF4A3728).withValues(alpha: 0.8),
                  ),
                ),
                const SizedBox(height: 10),
                TextFormField(
                  controller: _nameController,
                  style: const TextStyle(
                    color: Color(0xFF4A3728),
                    fontSize: 15,
                  ),
                  decoration: InputDecoration(
                    hintText: 'Contoh: Laskar Pelangi',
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
                    hintStyle: TextStyle(
                      color: const Color(0xFF8B6B4D).withValues(alpha: 0.3),
                      fontSize: 14,
                    ),
                  ),
                  validator: (value) {
                    if (value == null || value.trim().isEmpty) {
                      return 'Judul buku tidak boleh kosong';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 14),
                Obx(
                  () => _controller.isSearching.value
                      ? const Center(
                          child: Padding(
                            padding: EdgeInsets.symmetric(vertical: 8),
                            child: SizedBox(
                              width: 20,
                              height: 20,
                              child: CircularProgressIndicator(
                                strokeWidth: 2,
                                valueColor: AlwaysStoppedAnimation<Color>(
                                  Color(0xFFC49A6C),
                                ),
                              ),
                            ),
                          ),
                        )
                      : SizedBox(
                          width: double.infinity,
                          child: OutlinedButton.icon(
                            onPressed: () {
                              final title = _nameController.text.trim();
                              if (title.isEmpty) {
                                Get.snackbar(
                                  'Judul kosong',
                                  'Ketik judul buku terlebih dahulu',
                                  backgroundColor: const Color(0xFFFEE9E9),
                                  colorText: const Color(0xFFE57373),
                                  snackPosition: SnackPosition.TOP,
                                  borderRadius: 14,
                                  margin: const EdgeInsets.all(16),
                                );
                                return;
                              }
                              _controller.searchBookOnline(title);
                            },
                            icon:
                                const Icon(Icons.search_rounded, size: 20),
                            label: const Text(
                              'Cari Cover dari Internet',
                              style: TextStyle(
                                fontSize: 13,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                            style: OutlinedButton.styleFrom(
                              foregroundColor: const Color(0xFFC49A6C),
                              side: const BorderSide(
                                color: Color(0xFFC49A6C),
                              ),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(12),
                              ),
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 16, vertical: 12),
                            ),
                          ),
                        ),
                ),
                Obx(
                  () {
                    if (_controller.searchResults.isEmpty) {
                      return const SizedBox.shrink();
                    }
                    return Padding(
                      padding: const EdgeInsets.only(top: 10),
                      child: SizedBox(
                        height: 120,
                        child: ListView.separated(
                          scrollDirection: Axis.horizontal,
                          itemCount: _controller.searchResults.length,
                          separatorBuilder: (context, index) =>
                              const SizedBox(width: 10),
                          itemBuilder: (context, index) {
                            final result =
                                _controller.searchResults[index];
                            return GestureDetector(
                              onTap: () {
                                _imageFile.value = null;
                                _imagePathFromUrl.value = result.thumbnail;
                                Get.snackbar(
                                  'Cover dipilih',
                                  result.title,
                                  backgroundColor:
                                      const Color(0xFFE8F5E9),
                                  colorText: const Color(0xFF4CAF50),
                                  snackPosition: SnackPosition.TOP,
                                  borderRadius: 14,
                                  margin: const EdgeInsets.all(16),
                                );
                              },
                              child: Container(
                                width: 90,
                                padding: const EdgeInsets.all(6),
                                decoration: BoxDecoration(
                                  color: Colors.white,
                                  borderRadius: BorderRadius.circular(12),
                                  border: Border.all(
                                    color: _imagePathFromUrl.value ==
                                            result.thumbnail
                                        ? const Color(0xFFC49A6C)
                                        : const Color(0xFFC49A6C)
                                            .withValues(alpha: 0.1),
                                    width:
                                        _imagePathFromUrl.value ==
                                                result.thumbnail
                                            ? 2
                                            : 1,
                                  ),
                                ),
                                child: Column(
                                  children: [
                                    Expanded(
                                      child: ClipRRect(
                                        borderRadius:
                                            BorderRadius.circular(8),
                                        child: Container(
                                          color:
                                              const Color(0xFFF5EDE1),
                                          child: result
                                                  .thumbnail.isNotEmpty
                                              ? Image.network(
                                                  result.thumbnail,
                                                  fit: BoxFit.cover,
                                                  errorBuilder: (context,
                                                          error,
                                                          stackTrace) =>
                                                      Icon(
                                                    Icons.image_outlined,
                                                    size: 24,
                                                    color: const Color(
                                                            0xFF8B6B4D)
                                                        .withValues(
                                                            alpha: 0.3),
                                                  ),
                                                )
                                              : Icon(
                                                  Icons.image_outlined,
                                                  size: 24,
                                                  color: const Color(
                                                          0xFF8B6B4D)
                                                      .withValues(
                                                          alpha: 0.3),
                                                ),
                                        ),
                                      ),
                                    ),
                                    const SizedBox(height: 4),
                                    Text(
                                      result.title,
                                      maxLines: 1,
                                      overflow: TextOverflow.ellipsis,
                                      style: const TextStyle(
                                        fontSize: 9,
                                        color: Color(0xFF4A3728),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            );
                          },
                        ),
                      ),
                    );
                  },
                ),
                const SizedBox(height: 16),
                Text(
                  'Harga (Rp)',
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    color: const Color(0xFF4A3728).withValues(alpha: 0.8),
                  ),
                ),
                const SizedBox(height: 10),
                TextFormField(
                  controller: _priceController,
                  keyboardType: TextInputType.number,
                  style: const TextStyle(
                    color: Color(0xFF4A3728),
                    fontSize: 15,
                  ),
                  decoration: InputDecoration(
                    hintText: 'Contoh: 50000',
                    prefixText: 'Rp ',
                    prefixStyle: TextStyle(
                      color: const Color(0xFF4A3728).withValues(alpha: 0.4),
                      fontSize: 15,
                      fontWeight: FontWeight.w500,
                    ),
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
                    hintStyle: TextStyle(
                      color: const Color(0xFF8B6B4D).withValues(alpha: 0.3),
                      fontSize: 14,
                    ),
                  ),
                  validator: (value) {
                    if (value == null || value.trim().isEmpty) {
                      return 'Harga tidak boleh kosong';
                    }
                    if (int.tryParse(value.replaceAll('.', '')) == null) {
                      return 'Harga harus berupa angka';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 20),
                Text(
                  'Deskripsi',
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    color: const Color(0xFF4A3728).withValues(alpha: 0.8),
                  ),
                ),
                const SizedBox(height: 10),
                TextFormField(
                  controller: _reviewController,
                  maxLines: 4,
                  style: const TextStyle(
                    color: Color(0xFF4A3728),
                    fontSize: 15,
                  ),
                  decoration: InputDecoration(
                    hintText: 'Deskripsikan kondisi buku kamu...',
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
                    hintStyle: TextStyle(
                      color: const Color(0xFF8B6B4D).withValues(alpha: 0.3),
                      fontSize: 14,
                    ),
                  ),
                  validator: (value) {
                    if (value == null || value.trim().isEmpty) {
                      return 'Deskripsi tidak boleh kosong';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 24),
                Text(
                  'Lokasi COD Aman',
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    color: const Color(0xFF4A3728).withValues(alpha: 0.8),
                  ),
                ),
                const SizedBox(height: 10),
                Row(
                  children: [
                    Icon(
                      Icons.touch_app_rounded,
                      size: 16,
                      color: const Color(0xFFC49A6C).withValues(alpha: 0.7),
                    ),
                    const SizedBox(width: 6),
                    Text(
                      'Ketuk peta untuk memilih titik COD',
                      style: TextStyle(
                        fontSize: 12,
                        color:
                            const Color(0xFF8B6B4D).withValues(alpha: 0.7),
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                Obx(
                  () => ClipRRect(
                    borderRadius: BorderRadius.circular(18),
                    child: Container(
                      height: 200,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(18),
                        border: Border.all(
                          color: const Color(0xFFC49A6C)
                              .withValues(alpha: 0.15),
                          width: 1,
                        ),
                      ),
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(17),
                        child: FlutterMap(
                          options: MapOptions(
                            initialCenter:
                                const LatLng(-6.243572, 106.999554),
                            initialZoom: 15.0,
                            onTap: (tapPosition, latLng) {
                              _selectedLocation.value = latLng;
                            },
                          ),
                          children: [
                            TileLayer(
                              urlTemplate:
                                  'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
                              userAgentPackageName:
                                  'com.bookloop.bookloop',
                            ),
                            MarkerLayer(
                              markers: [
                                Marker(
                                  point: _selectedLocation.value,
                                  width: 80,
                                  height: 100,
                                  child: const Column(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      Icon(
                                        Icons.location_on_rounded,
                                        size: 40,
                                        color: Color(0xFFE57373),
                                      ),
                                      Text(
                                        'COD',
                                        style: TextStyle(
                                          fontSize: 10,
                                          fontWeight: FontWeight.bold,
                                          color: Color(0xFF4A3728),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 12),
                Obx(
                  () => Container(
                    width: double.infinity,
                    padding: const EdgeInsets.symmetric(
                        horizontal: 14, vertical: 12),
                    decoration: BoxDecoration(
                      color: const Color(0xFFF5EDE1),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Row(
                      children: [
                        Icon(
                          Icons.location_on_rounded,
                          size: 18,
                          color: const Color(0xFFC49A6C),
                        ),
                        const SizedBox(width: 8),
                        Expanded(
                          child: Text(
                            '${_selectedLocation.value.latitude.toStringAsFixed(5)}, ${_selectedLocation.value.longitude.toStringAsFixed(5)}',
                            style: TextStyle(
                              fontSize: 13,
                              fontWeight: FontWeight.w500,
                              color: const Color(0xFF4A3728)
                                  .withValues(alpha: 0.7),
                            ),
                          ),
                        ),
                        GestureDetector(
                          onTap: () {
                            _selectedLocation.value =
                                const LatLng(-6.243572, 106.999554);
                          },
                          child: Container(
                            padding: const EdgeInsets.all(6),
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: Icon(
                              Icons.refresh_rounded,
                              size: 16,
                              color: const Color(0xFFC49A6C),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 32),
                Obx(
                  () => SizedBox(
                    width: double.infinity,
                    height: 54,
                    child: ElevatedButton.icon(
                      onPressed: _isSaving.value
                          ? null
                          : () {
                              if (_formKey.currentState!.validate()) {
                                if (_imageFile.value == null &&
                                    _imagePathFromUrl.isEmpty) {
                                  Get.snackbar(
                                    'Foto diperlukan',
                                    'Ambil foto atau cari cover dari internet',
                                    backgroundColor:
                                        const Color(0xFFFEE9E9),
                                    colorText: const Color(0xFFE57373),
                                    snackPosition: SnackPosition.TOP,
                                    borderRadius: 14,
                                    margin: const EdgeInsets.all(16),
                                  );
                                  return;
                                }
                                _isSaving.value = true;
                                final String finalPath =
                                    _imagePathFromUrl.isNotEmpty
                                        ? _imagePathFromUrl.value
                                        : _imageFile.value!.path;
                                final int harga = int.tryParse(
                                        _priceController.text
                                            .replaceAll('.', '')) ??
                                    0;
                                final bookItem = BookItem(
                                  name: _nameController.text.trim(),
                                  review: _reviewController.text.trim(),
                                  imagePath: finalPath,
                                  price: harga,
                                  sellerName:
                                      _controller.profileName.value,
                                  sellerPhone:
                                      _controller.profilePhone.value,
                                  latitude:
                                      _selectedLocation.value.latitude,
                                  longitude:
                                      _selectedLocation.value.longitude,
                                );
                                _controller.insertBook(bookItem);
                                Future.delayed(
                                  const Duration(milliseconds: 300),
                                  () {
                                    _isSaving.value = false;
                                    Get.back();
                                  },
                                );
                              }
                            },
                      icon: _isSaving.value
                          ? const SizedBox(
                              width: 20,
                              height: 20,
                              child: CircularProgressIndicator(
                                strokeWidth: 2.5,
                                valueColor:
                                    AlwaysStoppedAnimation<Color>(
                                  Colors.white,
                                ),
                              ),
                            )
                          : const Icon(Icons.save_rounded, size: 20),
                      label: Text(
                        _isSaving.value
                            ? 'Menyimpan...'
                            : 'Simpan Iklan Buku',
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                          letterSpacing: 0.3,
                        ),
                      ),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFFC49A6C),
                        foregroundColor: Colors.white,
                        elevation: 0,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(16),
                        ),
                        shadowColor:
                            const Color(0xFFC49A6C).withValues(alpha: 0.3),
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 20),
              ],
            ),
          ),
        ),
      ),
    );
  }

  void _confirmBack() {
    if (_nameController.text.isNotEmpty ||
        _reviewController.text.isNotEmpty ||
        _priceController.text.isNotEmpty ||
        _imageFile.value != null ||
        _imagePathFromUrl.isNotEmpty) {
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
                    Icons.exit_to_app_rounded,
                    size: 28,
                    color: Color(0xFFE57373),
                  ),
                ),
                const SizedBox(height: 20),
                const Text(
                  'Batalkan Iklan?',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w600,
                    color: Color(0xFF4A3728),
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  'Data yang sudah diisi akan hilang',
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
                          padding:
                              const EdgeInsets.symmetric(vertical: 14),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                        child: Text(
                          'Lanjut Isi',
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
                          Get.back();
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFFE57373),
                          foregroundColor: Colors.white,
                          elevation: 0,
                          padding:
                              const EdgeInsets.symmetric(vertical: 14),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                        child: const Text(
                          'Yakin',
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
    } else {
      Get.back();
    }
  }

  void _pickImage() {
    Get.bottomSheet(
      Container(
        decoration: const BoxDecoration(
          color: Color(0xFFFEFAF3),
          borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
        ),
        child: Padding(
          padding: const EdgeInsets.fromLTRB(24, 16, 24, 32),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 50,
                height: 5,
                decoration: BoxDecoration(
                  color: const Color(0xFFC49A6C).withValues(alpha: 0.2),
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
              const SizedBox(height: 24),
              const Text(
                'Ambil Foto Buku',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w600,
                  color: Color(0xFF4A3728),
                ),
              ),
              const SizedBox(height: 8),
              Text(
                'Pilih sumber gambar',
                style: TextStyle(
                  fontSize: 13,
                  color: const Color(0xFF8B6B4D).withValues(alpha: 0.6),
                ),
              ),
              const SizedBox(height: 24),
              Row(
                children: [
                  Expanded(
                    child: GestureDetector(
                      onTap: () {
                        Get.back();
                        _pickFromSource(ImageSource.camera);
                      },
                      child: Container(
                        padding:
                            const EdgeInsets.symmetric(vertical: 28),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(18),
                          boxShadow: [
                            BoxShadow(
                              color: const Color(0xFF8B6B4D)
                                  .withValues(alpha: 0.06),
                              blurRadius: 12,
                              offset: const Offset(0, 4),
                            ),
                          ],
                        ),
                        child: const Column(
                          children: [
                            Icon(
                              Icons.camera_alt_rounded,
                              size: 40,
                              color: Color(0xFFC49A6C),
                            ),
                            SizedBox(height: 10),
                            Text(
                              'Kamera',
                              style: TextStyle(
                                fontSize: 14,
                                fontWeight: FontWeight.w600,
                                color: Color(0xFF4A3728),
                              ),
                            ),
                            SizedBox(height: 4),
                            Text(
                              'Jepret langsung',
                              style: TextStyle(
                                fontSize: 11,
                                color: Color(0xFF8B6B4D),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: GestureDetector(
                      onTap: () {
                        Get.back();
                        _pickFromSource(ImageSource.gallery);
                      },
                      child: Container(
                        padding:
                            const EdgeInsets.symmetric(vertical: 28),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(18),
                          boxShadow: [
                            BoxShadow(
                              color: const Color(0xFF8B6B4D)
                                  .withValues(alpha: 0.06),
                              blurRadius: 12,
                              offset: const Offset(0, 4),
                            ),
                          ],
                        ),
                        child: const Column(
                          children: [
                            Icon(
                              Icons.photo_library_rounded,
                              size: 40,
                              color: Color(0xFFC49A6C),
                            ),
                            SizedBox(height: 10),
                            Text(
                              'Galeri',
                              style: TextStyle(
                                fontSize: 14,
                                fontWeight: FontWeight.w600,
                                color: Color(0xFF4A3728),
                              ),
                            ),
                            SizedBox(height: 4),
                            Text(
                              'Pilih dari album',
                              style: TextStyle(
                                fontSize: 11,
                                color: Color(0xFF8B6B4D),
                              ),
                            ),
                          ],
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

  Future<void> _pickFromSource(ImageSource source) async {
    try {
      final XFile? pickedFile = await _picker.pickImage(
        source: source,
        imageQuality: 80,
        maxWidth: 1024,
      );
      if (pickedFile != null) {
        _imageFile.value = File(pickedFile.path);
        _imagePathFromUrl.value = '';
        _selectedImagePath.value = pickedFile.path;
      }
    } catch (e) {
      Get.snackbar(
        'Gagal',
        'Tidak dapat mengakses ${source == ImageSource.camera ? 'kamera' : 'galeri'}',
        backgroundColor: const Color(0xFFFEE9E9),
        colorText: const Color(0xFFE57373),
        snackPosition: SnackPosition.TOP,
        borderRadius: 14,
        margin: const EdgeInsets.all(16),
      );
    }
  }
}
