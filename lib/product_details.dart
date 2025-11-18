import 'package:flutter/material.dart';
import 'cart.dart';
import 'cart_screen.dart';

class ProductDeatils extends StatefulWidget {
  final String name;
  final String value;
  final String imagePath;
  const ProductDeatils({
    required this.name,
    required this.value,
    required this.imagePath,
    super.key,
  });

  @override
  State<ProductDeatils> createState() => _ProductDeatilsState();
}

class _ProductDeatilsState extends State<ProductDeatils> {
  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        appBar: AppBar(
          centerTitle: true,
          backgroundColor: Colors.yellow,
          title: Text(
            'Details',
            style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
          ),
        ),
        body: SingleChildScrollView(
          child: Padding(
            padding: EdgeInsets.all(16),
            child: Column(
              children: [
                Image.asset(
                  widget.imagePath,
                  height: 400,
                  width: 750,
                  fit: BoxFit.cover,
                
                ),
                SizedBox(height: 16),
                Text(
                  widget.name,
                  style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                ),
                Text(
                  widget.value,
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                ),
                SizedBox(height: 16),
                Text(
                  'This is a premium sneaker with top tier comfort and style perfect for everyday wears',
                  style: TextStyle(fontSize: 16),
                ),
                Spacer(),
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    padding: EdgeInsets.symmetric(horizontal: 40, vertical: 16),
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
                      MaterialPageRoute(builder: (_) => CartScreen()),
                    );
                  },
                  child: Text('Add to cart'),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
