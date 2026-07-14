import 'dart:math';

class BookRecommendation {
  final int id;
  final String title;
  final String thumbnail;
  final double rating;

  BookRecommendation({
    required this.id,
    required this.title,
    required this.thumbnail,
    required this.rating,
  });

  factory BookRecommendation.fromJson(Map<String, dynamic> json) {
    final int coverId = json['cover_i'] ?? 0;
    return BookRecommendation(
      id: json['key']?.hashCode ?? Random().nextInt(100000),
      title: json['title'] as String? ?? 'Unknown Title',
      thumbnail: coverId > 0
          ? 'https://covers.openlibrary.org/b/id/$coverId-M.jpg'
          : '',
      rating: (json['ratings_average'] as num?)?.toDouble() ?? 0.0,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'thumbnail': thumbnail,
      'rating': rating,
    };
  }
}

class BookItem {
  final int? id;
  final String name;
  final String review;
  final String imagePath;
  final int price;
  final String status;
  final String sellerName;
  final String sellerPhone;
  final double latitude;
  final double longitude;

  BookItem({
    this.id,
    required this.name,
    required this.review,
    required this.imagePath,
    this.price = 0,
    this.status = 'tersedia',
    this.sellerName = '',
    this.sellerPhone = '',
    required this.latitude,
    required this.longitude,
  });

  Map<String, dynamic> toMap() {
    return {
      if (id != null) 'id': id,
      'name': name,
      'review': review,
      'imagePath': imagePath,
      'price': price,
      'status': status,
      'sellerName': sellerName,
      'sellerPhone': sellerPhone,
      'latitude': latitude,
      'longitude': longitude,
    };
  }

  factory BookItem.fromMap(Map<String, dynamic> map) {
    return BookItem(
      id: map['id'] as int?,
      name: map['name'] as String? ?? '',
      review: map['review'] as String? ?? '',
      imagePath: map['imagePath'] as String? ?? '',
      price: (map['price'] as int?) ?? 0,
      status: (map['status'] as String?) ?? 'tersedia',
      sellerName: (map['sellerName'] as String?) ?? '',
      sellerPhone: (map['sellerPhone'] as String?) ?? '',
      latitude: (map['latitude'] as num?)?.toDouble() ?? 0.0,
      longitude: (map['longitude'] as num?)?.toDouble() ?? 0.0,
    );
  }

  BookItem copyWith({
    int? id,
    String? name,
    String? review,
    String? imagePath,
    int? price,
    String? status,
    String? sellerName,
    String? sellerPhone,
    double? latitude,
    double? longitude,
  }) {
    return BookItem(
      id: id ?? this.id,
      name: name ?? this.name,
      review: review ?? this.review,
      imagePath: imagePath ?? this.imagePath,
      price: price ?? this.price,
      status: status ?? this.status,
      sellerName: sellerName ?? this.sellerName,
      sellerPhone: sellerPhone ?? this.sellerPhone,
      latitude: latitude ?? this.latitude,
      longitude: longitude ?? this.longitude,
    );
  }
}
