import 'package:flutter/material.dart';
import 'product_details.dart';

class ProductCard extends StatefulWidget {
  final String name;
  final String value;
  final String imagePath;
  const ProductCard({
    required this.name,
    required this.value,
    required this.imagePath,
    super.key});

  @override
  State<ProductCard> createState() => _ProductCardState();
}

class _ProductCardState extends State<ProductCard> {
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
        MaterialPageRoute(builder: (_) => ProductDetails( // Corrected typo
          name: widget.name,
          value: widget.value,
          imagePath: widget.imagePath,
        )
        ));
      },
      child: Container(
        padding: EdgeInsets.all(16),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(8.0),
          color: Colors.white
        ),
        child: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                Icon(
                  Icons.shopping_cart
                )
              ]
            ),
            // Temporarily removed Image.asset to fix ImageCodecException
            // SizedBox(
            //   width: 100,
            //   height: 80,
            //   child: Image.asset(
            //     widget.imagePath,
            //     fit: BoxFit.cover
            //   )
            // ),
            SizedBox(height: 80), // Placeholder for image height
            Text(
              widget.name,
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold
              )
            ),
            Text( '\$' '${widget.value}',
            style: TextStyle(
              fontSize: 17,
              fontWeight: FontWeight.bold
            )
            )
          ]
        )
      ),
    );
  }
}
