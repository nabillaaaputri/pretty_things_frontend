import 'dart:async';
import '../models/product.dart';

class ApiService {
  // Singleton biar data tetap tersimpan selama aplikasi jalan
  static final ApiService _instance = ApiService._internal();
  factory ApiService() => _instance;
  ApiService._internal();

  String? _token; // simulasi login token

  final List<Map<String, dynamic>> _users = <Map<String, dynamic>>[];

  // Produk awal dengan gambar dari assets
  final List<Product> _products = [
    Product(
      id: 1,
      name: 'Scrunchie Pastel',
      description: 'Karet rambut lembut warna pink',
      price: 12000,
      imageUrl: 'assets/scrunchie_pastel.jpeg',
    ),
    Product(
      id: 2,
      name: 'Gelang Daisy',
      description: 'Gelang bunga putih lucu',
      price: 18000,
      imageUrl: 'assets/gelang_daisy.jpeg',
    ),
    Product(
      id: 3,
      name: 'Pouch Mini Bunny',
      description: 'Pouch mini motif kelinci',
      price: 25000,
      imageUrl: 'assets/pouch_mini_bunny.jpeg',
    ),
    Product(
      id: 4,
      name: 'Bando Kelinci',
      description: 'Bando kelinci lucu',
      price: 10000,
      imageUrl: 'assets/bando_kelinci.jpeg',
    ),
  ];

  // =======================
  // 🔐 AUTH SIMULASI
  // =======================
  Future<bool> register(String name, String email, String password) async {
    await Future.delayed(const Duration(seconds: 1));
    final exists = _users.any((u) => u['email'] == email);
    if (exists) return false;

    _users.add({'name': name, 'email': email, 'password': password});
    print('✅ Register sukses: $email');
    return true;
  }

  Future<bool> login(String email, String password) async {
    await Future.delayed(const Duration(seconds: 1));
    final user = _users.firstWhere(
      (u) => u['email'] == email && u['password'] == password,
      orElse: () => {},
    );

    if (user.isEmpty) return false;

    _token = 'dummy_token_${DateTime.now().millisecondsSinceEpoch}';
    print('✅ Login sukses: $email');
    return true;
  }

  Future<bool> logout() async {
    await Future.delayed(const Duration(milliseconds: 500));
    _token = null;
    print('🚪 Logout berhasil');
    return true;
  }

  bool get isLoggedIn => _token != null;

  // =======================
  // 🛍️ CRUD PRODUK
  // =======================

  Future<List<Product>> getProducts() async {
    await Future.delayed(const Duration(milliseconds: 400));
    return List<Product>.from(_products);
  }

  Future<Product?> getProduct(int id) async {
    await Future.delayed(const Duration(milliseconds: 300));
    return _products.firstWhere((p) => p.id == id, orElse: () => Product(id: 0, name: '', description: '', price: 0));
  }

  Future<Product?> createProduct(Product p) async {
    await Future.delayed(const Duration(milliseconds: 500));

    final newId = _products.isEmpty ? 1 : _products.last.id! + 1;

    // Jika user tidak pilih gambar, pakai placeholder default
    final newProduct = Product(
      id: newId,
      name: p.name,
      description: p.description,
      price: p.price,
      imageUrl: p.imageUrl ?? 'assets/placeholder.jpeg',
    );

    _products.add(newProduct);
    print('✨ Produk ditambahkan: ${p.name}');
    return newProduct;
  }

  Future<bool> updateProduct(Product p) async {
    await Future.delayed(const Duration(milliseconds: 400));
    final index = _products.indexWhere((x) => x.id == p.id);
    if (index == -1) return false;
    _products[index] = p;
    print('🪞 Produk diperbarui: ${p.name}');
    return true;
  }

  Future<bool> deleteProduct(int id) async {
    await Future.delayed(const Duration(milliseconds: 300));
    _products.removeWhere((p) => p.id == id);
    print('🗑️ Produk dengan ID $id dihapus');
    return true;
  }
}
