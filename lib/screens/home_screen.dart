import 'dart:io';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';
import 'package:bookloop/controllers/book_controller.dart';
import 'package:bookloop/model/book_models.dart';

class HomeScreen extends StatelessWidget {
  HomeScreen({super.key});

  final BookController _controller = Get.find();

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
              'Jelajahi',
              style: TextStyle(
                fontSize: 26,
                fontWeight: FontWeight.w700,
                color: Color(0xFF4A3728),
              ),
            ),
            Text(
              'Buku bekas yang tersedia',
              style: TextStyle(
                fontSize: 13,
                color: const Color(0xFF8B6B4D).withValues(alpha: 0.6),
              ),
            ),
          ],
        ),
      ),
      body: Obx(
        () {
          if (_controller.bookLocalList.isEmpty) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.storefront_outlined,
                    size: 64,
                    color: const Color(0xFF8B6B4D).withValues(alpha: 0.25),
                  ),
                  const SizedBox(height: 16),
                  Text(
                    'Belum ada buku dijual',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w500,
                      color: const Color(0xFF8B6B4D).withValues(alpha: 0.5),
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    'Buka Iklan Saya untuk mulai menjual',
                    style: TextStyle(
                      fontSize: 13,
                      color: const Color(0xFF8B6B4D).withValues(alpha: 0.35),
                    ),
                  ),
                ],
              ),
            );
          }

          return RefreshIndicator(
            onRefresh: () => _controller.getBookLocal(),
            color: const Color(0xFFC49A6C),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: GridView.builder(
                physics: const AlwaysScrollableScrollPhysics(),
                padding: const EdgeInsets.only(top: 8, bottom: 24),
                gridDelegate:
                    const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  childAspectRatio: 0.68,
                  crossAxisSpacing: 14,
                  mainAxisSpacing: 14,
                ),
                itemCount: _controller.bookLocalList.length,
                itemBuilder: (context, index) {
                  final book = _controller.bookLocalList[index];
                  return _buildBookCard(book, context);
                },
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildBookCard(BookItem book, BuildContext context) {
    return GestureDetector(
      behavior: HitTestBehavior.translucent,
      onTap: () => _showBookDetail(book),
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(18),
          boxShadow: [
            BoxShadow(
              color: const Color(0xFF8B6B4D).withValues(alpha: 0.08),
              blurRadius: 16,
              offset: const Offset(0, 6),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              flex: 4,
              child: ClipRRect(
                borderRadius:
                    const BorderRadius.vertical(top: Radius.circular(18)),
                child: Stack(
                  children: [
                    Container(
                      width: double.infinity,
                      decoration: BoxDecoration(
                        color: const Color(0xFFF5EDE1),
                      ),
                      child: _buildImage(book.imagePath),
                    ),
                    Positioned(
                      top: 8,
                      right: 8,
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 8, vertical: 4),
                        decoration: BoxDecoration(
                          color: book.status == 'tersedia'
                              ? const Color(0xFF4CAF50)
                                  .withValues(alpha: 0.9)
                              : const Color(0xFFE57373)
                                  .withValues(alpha: 0.9),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Text(
                          book.status == 'tersedia'
                              ? 'TERSEDIA'
                              : 'TERJUAL',
                          style: const TextStyle(
                            fontSize: 9,
                            fontWeight: FontWeight.w700,
                            color: Colors.white,
                            letterSpacing: 0.5,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            Expanded(
              flex: 2,
              child: Padding(
                padding:
                    const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      book.name,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w600,
                        color: Color(0xFF4A3728),
                        height: 1.3,
                      ),
                    ),
                    const Spacer(),
                    Row(
                      children: [
                        Text(
                          'Rp${_formatPrice(book.price)}',
                          style: const TextStyle(
                            fontSize: 13,
                            fontWeight: FontWeight.w700,
                            color: Color(0xFFC49A6C),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 2),
                    Row(
                      children: [
                        Icon(
                          Icons.person_outline_rounded,
                          size: 11,
                          color: const Color(0xFF8B6B4D)
                              .withValues(alpha: 0.45),
                        ),
                        const SizedBox(width: 3),
                        Text(
                          book.sellerName.isNotEmpty
                              ? book.sellerName
                              : 'Anonim',
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            fontSize: 10,
                            color: const Color(0xFF8B6B4D)
                                .withValues(alpha: 0.45),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildImage(String path) {
    if (path.startsWith('http://') || path.startsWith('https://')) {
      return Image.network(
        path,
        fit: BoxFit.cover,
        errorBuilder: (context, error, stackTrace) {
          return Center(
            child: Icon(
              Icons.image_outlined,
              size: 48,
              color: const Color(0xFF8B6B4D).withValues(alpha: 0.3),
            ),
          );
        },
      );
    }
    if (path.isNotEmpty) {
      return Image.file(
        File(path),
        fit: BoxFit.cover,
        errorBuilder: (context, error, stackTrace) {
          return Center(
            child: Icon(
              Icons.image_outlined,
              size: 48,
              color: const Color(0xFF8B6B4D).withValues(alpha: 0.3),
            ),
          );
        },
      );
    }
    return Center(
      child: Icon(
        Icons.image_outlined,
        size: 48,
        color: const Color(0xFF8B6B4D).withValues(alpha: 0.3),
      ),
    );
  }

  String _formatPrice(int price) {
    String text = price.toString();
    String result = '';
    int count = 0;
    for (int i = text.length - 1; i >= 0; i--) {
      if (count > 0 && count % 3 == 0) {
        result = '.$result';
      }
      result = text[i] + result;
      count++;
    }
    return result;
  }

  void _showBookDetail(BookItem book) {
    final LatLng bookLocation = LatLng(book.latitude, book.longitude);
    Get.bottomSheet(
      Container(
        decoration: const BoxDecoration(
          color: Color(0xFFFEFAF3),
          borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
        ),
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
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
              ClipRRect(
                borderRadius: BorderRadius.circular(18),
                child: Container(
                  width: double.infinity,
                  height: 280,
                  color: const Color(0xFFF5EDE1),
                  child: Stack(
                    children: [
                      _buildImage(book.imagePath),
                      Positioned(
                        top: 12,
                        right: 12,
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 12, vertical: 6),
                          decoration: BoxDecoration(
                            color: book.status == 'tersedia'
                                ? const Color(0xFF4CAF50)
                                    .withValues(alpha: 0.9)
                                : const Color(0xFFE57373)
                                    .withValues(alpha: 0.9),
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: Text(
                            book.status == 'tersedia'
                                ? 'TERSEDIA'
                                : 'TERJUAL',
                            style: const TextStyle(
                              fontSize: 11,
                              fontWeight: FontWeight.w700,
                              color: Colors.white,
                              letterSpacing: 0.5,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 20),
              Text(
                book.name,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.w700,
                  color: Color(0xFF4A3728),
                ),
              ),
              const SizedBox(height: 8),
              Text(
                'Rp${_formatPrice(book.price)}',
                style: const TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.w700,
                  color: Color(0xFFC49A6C),
                ),
              ),
              const SizedBox(height: 6),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.person_outline_rounded,
                    size: 16,
                    color: const Color(0xFF8B6B4D).withValues(alpha: 0.5),
                  ),
                  const SizedBox(width: 4),
                  Text(
                    'Dijual oleh ${book.sellerName.isNotEmpty ? book.sellerName : "Anonim"}',
                    style: TextStyle(
                      fontSize: 13,
                      color: const Color(0xFF8B6B4D).withValues(alpha: 0.6),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(14),
                ),
                child: Text(
                  book.review,
                  style: TextStyle(
                    fontSize: 14,
                    color: const Color(0xFF8B6B4D).withValues(alpha: 0.7),
                    height: 1.5,
                  ),
                ),
              ),
              const SizedBox(height: 14),
              ClipRRect(
                borderRadius: BorderRadius.circular(18),
                child: Container(
                  height: 160,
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
                        initialCenter: bookLocation,
                        initialZoom: 15.0,
                        interactionOptions: const InteractionOptions(
                          flags: InteractiveFlag.none,
                        ),
                      ),
                      children: [
                        TileLayer(
                          urlTemplate:
                              'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
                          userAgentPackageName: 'com.bookloop.bookloop',
                        ),
                        MarkerLayer(
                          markers: [
                            Marker(
                              point: bookLocation,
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
              const SizedBox(height: 12),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: const Color(0xFFF5EDE1),
                  borderRadius: BorderRadius.circular(14),
                ),
                child: Row(
                  children: [
                    const Icon(
                      Icons.location_on_rounded,
                      size: 18,
                      color: Color(0xFFC49A6C),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        '${book.latitude.toStringAsFixed(5)}, ${book.longitude.toStringAsFixed(5)}',
                        style: const TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.w500,
                          color: Color(0xFF4A3728),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 24),
              if (book.status == 'tersedia')
                SizedBox(
                  width: double.infinity,
                  height: 50,
                  child: ElevatedButton.icon(
                    onPressed: () => _openWhatsApp(book),
                    icon: const Icon(Icons.chat_rounded, size: 20),
                    label: Text(
                      'Hubungi Penjual${book.sellerPhone.isNotEmpty ? " (${book.sellerPhone})" : ""}',
                      style: const TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF25D366),
                      foregroundColor: Colors.white,
                      elevation: 0,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(14),
                      ),
                    ),
                  ),
                ),
              if (book.status == 'tersedia') const SizedBox(height: 10),
              SizedBox(
                width: double.infinity,
                height: 50,
                child: ElevatedButton(
                  onPressed: () => Get.back(),
                  style: ElevatedButton.styleFrom(
                    backgroundColor:
                        const Color(0xFFC49A6C).withValues(alpha: 0.15),
                    foregroundColor: const Color(0xFF4A3728),
                    elevation: 0,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14),
                    ),
                  ),
                  child: const Text(
                    'Tutup',
                    style: TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 8),
            ],
          ),
        ),
      ),
    );
  }

  void _openWhatsApp(BookItem book) {
    final String phone = book.sellerPhone;
    if (phone.isEmpty) {
      Get.snackbar(
        'Penjual belum isi nomor WA',
        'Silakan cek kembali nanti',
        backgroundColor: const Color(0xFFFEE9E9),
        colorText: const Color(0xFFE57373),
        snackPosition: SnackPosition.TOP,
        borderRadius: 14,
        margin: const EdgeInsets.all(16),
      );
      return;
    }
    Get.snackbar(
      'Hubungi Penjual',
      'WhatsApp: +62 $phone',
      backgroundColor: const Color(0xFFE8F5E9),
      colorText: const Color(0xFF4CAF50),
      snackPosition: SnackPosition.TOP,
      borderRadius: 14,
      margin: const EdgeInsets.all(16),
    );
  }
}
