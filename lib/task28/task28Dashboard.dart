import 'package:flutter/material.dart';

class Task28dashboard extends StatefulWidget {
  const Task28dashboard({super.key});

  @override
  State<Task28dashboard> createState() =>
      _Task28dashboardState();
}

class _Task28dashboardState
    extends State<Task28dashboard> {

  List<Map<String, String>> products = [
    {
      "name": "Laptop",
      "price": "50000",
      "image":
      "https://picsum.photos/200",
    },
    {
      "name": "Phone",
      "price": "25000",
      "image":
      "https://picsum.photos/201",
    },
    {
      "name": "Watch",
      "price": "5000",
      "image":
      "https://picsum.photos/202",
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Products"),
      ),
      body: SizedBox(
        height: 250,
        child: ListView.builder(
          scrollDirection: Axis.horizontal,
          itemCount: products.length,
          itemBuilder: (context, index) {
            return Container(
              width: 180,
              margin: const EdgeInsets.all(10),
              child: Card(
                child: Column(
                  children: [
                    Image.network(
                      products[index]["image"]!,
                      height: 120,
                      width: 180,
                      fit: BoxFit.cover,
                    ),
                    const SizedBox(height: 10),
                    Text(
                      products[index]["name"]!,
                    ),
                    Text(
                      "₹${products[index]["price"]}",
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}