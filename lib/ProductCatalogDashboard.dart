import 'package:flutter/material.dart';

class ProductCatalogDashboard
    extends StatelessWidget {
  const ProductCatalogDashboard(
      {super.key});

  @override
  Widget build(BuildContext context) {
    List<Map<String, String>> products =
    [
      {
        "name": "Laptop",
        "price": "50000",
      },
      {
        "name": "Phone",
        "price": "25000",
      },
      {
        "name": "Watch",
        "price": "5000",
      },
    ];

    return Scaffold(
      appBar: AppBar(
        title:
        const Text("Product Catalog"),
      ),
      body: ListView.builder(
        itemCount: products.length,
        itemBuilder:
            (context, index) {
          return Card(
            margin:
            const EdgeInsets.all(10),
            child: ListTile(
              leading: Image.network(
                "https://picsum.photos/100",
              ),
              title: Text(
                products[index]["name"]!,
              ),
              subtitle: Text(
                "₹${products[index]["price"]}",
              ),
            ),
          );
        },
      ),
    );
  }
}