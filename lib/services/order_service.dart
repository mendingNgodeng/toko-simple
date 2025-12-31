import 'dart:convert';
import 'package:http/http.dart' as http;
import '../config/api_config.dart';
import '../models/order_model.dart';
class OrderService {
  static Future<void> createOrder({
    required String userId,
    required String productId,
    required int quantity,
  }) async {
    final response = await http.post(
      Uri.parse('${ApiConfig.baseUrl}/order'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({
        'userId': userId,
        'items': [
          {
            'productId': productId,
            'quantity': quantity,
          }
        ],
      }),
    );

    if (response.statusCode != 201 && response.statusCode != 200) {
      throw Exception('Failed to create order');
    }
  }


   static Future<List<Order>> getOrdersByUser(String userId) async {
    final response = await http.get(
      Uri.parse('${ApiConfig.baseUrl}/order/user/$userId'),
      headers: {'Content-Type': 'application/json'},
    );

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body) as List;
      return data.map((e) => Order.fromJson(e)).toList();
    } else {
      throw Exception('Failed to load orders');
    }
  }

  static Future<Order> getOrderById(String orderId) async {
  final response = await http.get(
    Uri.parse('${ApiConfig.baseUrl}/order/$orderId'),
    headers: {'Content-Type': 'application/json'},
  );

  if (response.statusCode == 200) {
    final data = jsonDecode(response.body);
    return Order.fromJson(data);
  } else {
    throw Exception('Failed to load order');
  }
}

}
