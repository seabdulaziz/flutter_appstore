import 'package:flutter/material.dart';
import 'package:hive/hive.dart';
import '../models/product.dart';
import '../services/api_service.dart';

class ProductProvider extends ChangeNotifier {
  final ApiService _api = ApiService();
  List<Product> _products = [];
  List<Product> get products => _products;

  List<Product> _filtered = [];
  List<Product> get filtered => _filtered;

  List<String> _categories = [];
  List<String> get categories => _categories;

  bool _loading = false;
  bool get loading => _loading;

  String _error = '';
  String get error => _error;

  final Box<Product> _favBox = Hive.box<Product>('favorites');
  ProductProvider() {
    fetchProducts();
    fetchCategories();
  }
  Future<void> fetchProducts() async {
    _loading = true;
    _error = '';
    notifyListeners();
    try {
      _products = await _api.fetchAllProducts();
      _filtered = List.from(_products);
    } catch (e) {
      _error = e.toString();
    }
    _loading = false;
    notifyListeners();
  }
  Future<void> fetchCategories() async {
    try {
      _categories = await _api.fetchCategories();
    } catch (_) {}
    notifyListeners();
  }
  void filterByCategory(String category) async {
    _loading = true;
    notifyListeners();
    try {
      _filtered = await _api.fetchProductsByCategory(category);
    } catch (e) {
      _error = e.toString();
    }
    _loading = false;
    notifyListeners();
  }
  void clearFilter() {
    _filtered = List.from(_products);
    notifyListeners();
  }
  void search(String query) {
    if (query.isEmpty) {
      _filtered = List.from(_products);
    } else {
      _filtered = _products
          .where((p) => p.title.toLowerCase().contains(query.toLowerCase()))
          .toList();
    }
    notifyListeners();
  }
  List<Product> get favorites => _favBox.values.toList();
  bool isFavorite(Product p) =>
      _favBox.values.any((element) => element.id == p.id);
  void toggleFavorite(Product p) {
    final existingKey = _favBox.keys.firstWhere(
          (key) => _favBox.get(key)?.id == p.id,
      orElse: () => null,
    );
    if (existingKey != null) {
      _favBox.delete(existingKey);
    } else {
      _favBox.add(p);
    }
    notifyListeners();
  }
}
