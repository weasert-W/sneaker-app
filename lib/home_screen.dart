import 'package:flutter/material.dart';
import 'product_card.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        centerTitle: true,
        title: Text('E-commerce', style: TextStyle(
          fontSize: 26,
          fontWeight: FontWeight.bold,
          color: Colors.white
        ),
        ),
        backgroundColor: Colors.yellow,
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              Row(
                children: [
                  Expanded(
                    child: ProductCard(
                      name: 'Jordan',
                      value: '23.0',
                      imagePath: 'assets/images/shoes/sneaker1.png',
                    )
                    ),
                    SizedBox(width: 14),
                    Expanded(
                      child: ProductCard(
                        name: 'Nike', 
                        value: '120.0', 
                        imagePath: 'assets/images/shoes/sneaker2.png'
                        )
                      )
                    ]
                    ),
                    SizedBox(height: 20),
                    Row(
                children: [
                  Expanded(
                    child: ProductCard(
                      name: 'Jordan',
                      value: '23.0',
                      imagePath: 'assets/images/shoes/sneaker3.png',
                    )
                    ),
                    SizedBox(width: 16),
                    Expanded(
                      child: ProductCard(
                        name: 'Nike', 
                        value: '120.0', 
                        imagePath: 'assets/images/shoes/sneaker4.png'
                        )
                      )
                    ]
                    ),
                    SizedBox(height: 20),
                    Row(
                children: [
                  Expanded(
                    child: ProductCard(
                      name: 'Jordan',
                      value: '23.0',
                      imagePath: 'assets/images/shoes/sneaker5.png',
                    )
                    ),
                    SizedBox(width: 16),
                    Expanded(
                      child: ProductCard(
                        name: 'Nike', 
                        value: '120.0', 
                        imagePath: 'assets/images/shoes/sneaker6.png'
                        )
                      )
                    ]
                    ),

            ],
          ),
        ),
      ),
    );
  }
}
