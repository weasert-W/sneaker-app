// cart.dart

class Product {
  final String name;
  final String value;
  final String imagePath;

  Product({required this.name, required this.value, required this.imagePath});
}

// Simple global cart list (for demo purposes)
List<Product> cart = [];
