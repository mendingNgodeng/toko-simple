class Product {
  final String id;
  final String name;
  final int price;
  final int stock;

  Product({
    required this.id,
    required this.name,
    required this.price,
    required this.stock,
  });

  factory Product.fromJson(Map<String, dynamic> json) {
    return Product(
      id: json['id'], // MongoDB ObjectId
      name: json['name'],
      price: json['price'],
      stock: json['stock'],
    );
  }
}