import 'dart:convert';
import 'package:http/http.dart' as http;
import '../config/api_config.dart';
import '../models/product_model.dart';

class ProductService {
  static Future<List<Product>> getProducts() async {
    final response = await http.get(
      Uri.parse('${ApiConfig.baseUrl}/products'),
      headers: {
        'Content-Type': 'application/json',
       
      },
    );

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body) as List;
      return data.map((e) => Product.fromJson(e)).toList();
    } else {
      throw Exception('Failed to load products');
    }
  }
  static Future<void> createProduct({
    required String name,
    required int price,
    required int stock,
  }) async {
    final response = await http.post(
      Uri.parse('${ApiConfig.baseUrl}/products'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({
        'name': name,
        'price': price,
        'stock': stock,
      }),
    );

    if (response.statusCode != 201) {
      throw Exception('Failed to create product');
    }
  }
 static Future<void> updateProduct(Product product) async {
  final response = await http.put(
    Uri.parse('${ApiConfig.baseUrl}/products/${product.id}'),
    headers: {'Content-Type': 'application/json'},
    body: jsonEncode({
      'name': product.name,
      'price': product.price,
      'stock': product.stock,
    }),
  );

  if (response.statusCode != 200) {
    throw Exception('Failed to update product');
  }
}
static Future<void> deleteProduct(String id) async {
  final response = await http.delete(
    Uri.parse('${ApiConfig.baseUrl}/products/$id'),
  );

  if (response.statusCode != 200) {
    throw Exception('Failed to delete product');
  }
}


}
