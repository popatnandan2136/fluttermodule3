import 'package:flutter/material.dart';

class ResponsiveGridScreen extends StatelessWidget {
  const ResponsiveGridScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final products = [
      "Laptop",
      "Mobile",
      "Watch",
      "Headphones",
      "Camera",
      "Speaker",
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text("Responsive Grid"),
      ),
      body: GridView.builder(
        padding: const EdgeInsets.all(12),
        gridDelegate:
        const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          crossAxisSpacing: 10,
          mainAxisSpacing: 10,
          childAspectRatio: 1,
        ),
        itemCount: products.length,
        itemBuilder: (context, index) {
          return Container(
            decoration: BoxDecoration(
              color: Colors.blue.shade100,
              borderRadius:
              BorderRadius.circular(12),
            ),
            child: Center(
              child: Text(
                products[index],
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}