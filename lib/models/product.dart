import 'dart:typed_data';

class Product {
  final int? id;
  final String name;
  final String description;
  final int price;
  final String? imageUrl; // untuk gambar dari assets/manual
  final Uint8List? imageBytes; // ✨ untuk gambar dari file picker

  Product({
    this.id,
    required this.name,
    required this.description,
    required this.price,
    this.imageUrl,
    this.imageBytes,
  });

  factory Product.fromJson(Map<String, dynamic> json) => Product(
        id: json['id'] is int
            ? json['id']
            : (json['id'] != null ? int.parse('${json['id']}') : null),
        name: json['name'] ?? '',
        description: json['description'] ?? '',
        price: json['price'] is int
            ? json['price']
            : int.tryParse('${json['price']}') ?? 0,
        imageUrl: json['imageUrl'] ?? json['image_url'],
        // ⚠️ catatan: imageBytes tidak bisa diambil dari JSON (karena bukan backend)
      );

  Map<String, dynamic> toJson() => {
        if (id != null) 'id': id,
        'name': name,
        'description': description,
        'price': price,
        if (imageUrl != null) 'imageUrl': imageUrl,
        // imageBytes tidak disimpan di JSON
      };
}
