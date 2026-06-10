import 'package:flutter/material.dart';

class FlipkartProductCardScreen extends StatelessWidget {
  const FlipkartProductCardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Flipkart Product Card"),
      ),
      body: Center(
        child: Container(
          width: 250,
          padding: const EdgeInsets.all(12),
          margin: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            border: Border.all(color: Colors.grey.shade300),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Image.network(
                "https://picsum.photos/200",
                height: 150,
                fit: BoxFit.cover,
              ),
              const SizedBox(height: 10),
              const Text(
                "Wireless Headphones",
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 8),
              const Text(
                "₹1,999",
                style: TextStyle(
                  fontSize: 16,
                  color: Colors.green,
                ),
              ),
              const SizedBox(height: 12),
              ElevatedButton(
                onPressed: () {},
                child: const Text("Buy Now"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}