import 'package:flutter/material.dart';
import '../../models/product_model.dart';
import '../../services/product_service.dart';
import '../../services/order_service.dart';
import '../../widgets/app_drawer.dart';

class OrderProductPage extends StatefulWidget {
  final String userId;

  const OrderProductPage({super.key, required this.userId});

  @override
  State<OrderProductPage> createState() => _OrderProductPageState();
}

class _OrderProductPageState extends State<OrderProductPage> {
  late Future<List<Product>> futureProducts;
  final Map<String, int> quantities = {};

  @override
  void initState() {
    super.initState();
    futureProducts = ProductService.getProducts();
  }

  void increase(Product product) {
    setState(() {
      quantities[product.id] =
          (quantities[product.id] ?? 1) + 1;
      if (quantities[product.id]! > product.stock) {
        quantities[product.id] = product.stock;
      }
    });
  }

  void decrease(Product product) {
    setState(() {
      final current = quantities[product.id] ?? 1;
      if (current > 1) {
        quantities[product.id] = current - 1;
      }
    });
  }

  Future<void> order(Product product) async {
    final qty = quantities[product.id] ?? 1;

    try {
      await OrderService.createOrder(
        userId: widget.userId,
        productId: product.id,
        quantity: qty,
      );

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Order success')),
      );
    } catch (_) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Order failed')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Order Products')),
      drawer: AppDrawer(userId:widget.userId),
      body: FutureBuilder<List<Product>>(
        future: futureProducts,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          if (snapshot.hasError) {
            return Center(child: Text('Error: ${snapshot.error}'));
          }

          final products = snapshot.data!;

          return ListView.builder(
            itemCount: products.length,
            itemBuilder: (context, index) {
              final product = products[index];
              final qty = quantities[product.id] ?? 1;

              return Card(
                margin: const EdgeInsets.all(12),
                child: Padding(
                  padding: const EdgeInsets.all(12),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        product.name,
                        style: const TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text('Price: Rp ${product.price}'),
                      Text('Stock: ${product.stock}'),
                      const SizedBox(height: 10),
                      Row(
                        children: [
                          IconButton(
                            onPressed: () => decrease(product),
                            icon: const Icon(Icons.remove),
                          ),
                          Text('$qty'),
                          IconButton(
                            onPressed: () => increase(product),
                            icon: const Icon(Icons.add),
                          ),
                          const Spacer(),
                          ElevatedButton(
                            onPressed: product.stock == 0
                                ? null
                                : () => order(product),
                            child: const Text('ORDER'),
                          ),
                        ],
                      )
                    ],
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
