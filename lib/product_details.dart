import 'package:flutter/material.dart';
import 'cart.dart';
import 'cart_screen.dart';

class ProductDetails extends StatefulWidget {
  final String name;
  final String value;
  final String imagePath;
  const ProductDetails({
    Key? key,
    required this.name,
    required this.value,
    required this.imagePath,
  }) : super(key: key);

  @override
  State<ProductDetails> createState() => _ProductDetailsState();
}

class _ProductDetailsState extends State<ProductDetails> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        backgroundColor: Colors.yellow,
        title: const Text(
          'Details',
          style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
        ),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Temporarily removed Image.asset to fix ImageCodecException
              // Image.asset(
              //   widget.imagePath,
              //   height: 400,
              //   width: double.infinity, // Use infinity to fill available width
              //   fit: BoxFit.cover,
              // ),
              Container(
                height: 400,
                width: double.infinity,
                color: Colors.grey[300], // Placeholder color
                alignment: Alignment.center,
                child: const Text('Image Placeholder', style: TextStyle(color: Colors.black54)),
              ),
              const SizedBox(height: 16),
              Text(
                widget.name,
                style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 8),
              Text(
                '\$${widget.value}',
                style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 16),
              const Text(
                'This is a premium sneaker with top tier comfort and style perfect for everyday wears',
                style: TextStyle(fontSize: 16),
              ),
              const SizedBox(height: 30), // Increased spacing before button
              Center( // Center the button
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 16),
                    backgroundColor: Colors.black, // Set button background color
                    foregroundColor: Colors.white, // Set button text color
                  ),
                  onPressed: () {
                    cart.add(
                      Product(
                        name: widget.name,
                        value: widget.value,
                        imagePath: widget.imagePath,
                      ),
                    );
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (_) => const CartScreen()),
                    );
                  },
                  child: const Text('Add to cart', style: TextStyle(fontSize: 18)),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
