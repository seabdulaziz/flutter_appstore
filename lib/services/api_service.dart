import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/product.dart';

class ApiService {
  static const base = 'https://fakestoreapi.com';
  Future<List<Product>> fetchAllProducts() async {
    final res = await http.get(Uri.parse('$base/products'));
    if (res.statusCode == 200) {
      final List data = json.decode(res.body);
      return data.map((e) => Product.fromJson(e)).toList();
    }
    throw Exception('Failed to load products');
  }
  Future<List<String>> fetchCategories() async {
    final res = await http.get(Uri.parse('$base/products/categories'));
    if (res.statusCode == 200) {
      final List data = json.decode(res.body);
      return data.cast<String>();
    }
    throw Exception('Failed to load categories');
  }
  Future<List<Product>> fetchProductsByCategory(String category) async {
    final res = await http.get(Uri.parse('$base/products/category/$category'));
    if (res.statusCode == 200) {
      final List data = json.decode(res.body);
      return data.map((e) => Product.fromJson(e)).toList();
    }
    throw Exception('Failed to load products for category');
  }
}
