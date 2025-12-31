import 'package:flutter/material.dart';
import '../pages/product/product.dart';
import '../pages/order/order_product.dart';
import '../pages/auth/login.dart';
import '../pages/order/order_history.dart';
// import '../pages/order/order_detail.dart';

class AppDrawer extends StatelessWidget {
  final String userId;

  const AppDrawer({
    super.key,
    required this.userId,
  });

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: Column(
        children: [
          UserAccountsDrawerHeader(
            decoration: const BoxDecoration(color: Colors.blue),
            accountName: const Text('Welcome'),
            accountEmail: Text("Email"),
            currentAccountPicture: const CircleAvatar(
              child: Icon(Icons.person, size: 40),
            ),
          ),

          /// PRODUCTS (ADMIN)
          ListTile(
            leading: const Icon(Icons.inventory),
            title: const Text('Products (Admin)'),
            onTap: () {
              Navigator.pop(context); // 🔒 WAJIB
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(
                  builder: (_) => ProductPage(userId: userId),
                ),
              );
            },
          ),

          /// ORDER PAGE
          ListTile(
            leading: const Icon(Icons.shopping_cart),
            title: const Text('Order Products'),
            onTap: () {
              Navigator.pop(context); // 🔒 WAJIB
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(
                  builder: (_) => OrderProductPage(userId: userId),
                ),
              );
            },
          ),

// Order user
ListTile(
  leading: const Icon(Icons.receipt_long),
  title: const Text('My Orders'),
  onTap: () {
    Navigator.pop(context);
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(
        builder: (_) => OrderHistoryPage(userId: userId),
      ),
    );
  },
),


          const Spacer(),
          const Divider(),

          /// LOGOUT
          ListTile(
            leading: const Icon(Icons.logout),
            title: const Text('Logout'),
            onTap: () {
              Navigator.pop(context);
              Navigator.pushAndRemoveUntil(
                context,
                MaterialPageRoute(
                  builder: (_) => const LoginPage(),
                ),
                (route) => false,
              );
            },
          ),
        ],
      ),
    );
  }
}
