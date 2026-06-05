import 'package:flutter/material.dart';

class Task10dashboard extends StatefulWidget {
  const Task10dashboard({super.key});

  @override
  State<Task10dashboard> createState() => _Task10dashboardState();
}

class _Task10dashboardState extends State<Task10dashboard> {
  List<String> items = [
    "Laptop",
    "Mobile",
    "Headphones",
    "Keyboard",
    "Mouse",
  ];

  int cartCount = 0;

  void addToCart() {
    setState(() {
      cartCount++;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Shopping Cart ($cartCount)"),
      ),
      body: ListView.builder(
        itemCount: items.length,
        itemBuilder: (context, index) {
          return ListTile(
            title: Text(items[index]),
            trailing: ElevatedButton(
              onPressed: addToCart,
              child: Text("Add to Cart"),
            ),
          );
        },
      ),
    );
  }
}
