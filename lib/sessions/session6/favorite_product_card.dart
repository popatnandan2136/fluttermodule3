import 'package:flutter/material.dart';

class FavoriteProductScreen extends StatefulWidget {
  const FavoriteProductScreen({super.key});

  @override
  State<FavoriteProductScreen> createState() =>
      _FavoriteProductScreenState();
}

class _FavoriteProductScreenState
    extends State<FavoriteProductScreen> {
  bool isFavorite = false;

  void toggleFavorite() {
    setState(() {
      isFavorite = !isFavorite;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Favorite Product"),
      ),
      body: Center(
        child: GestureDetector(
          onTap: toggleFavorite,
          child: Card(
            elevation: 4,
            child: Container(
              width: 250,
              padding: const EdgeInsets.all(16),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Icon(
                    Icons.shopping_bag,
                    size: 80,
                  ),
                  const SizedBox(height: 10),
                  const Text(
                    "Smart Watch",
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 10),
                  Icon(
                    isFavorite
                        ? Icons.star
                        : Icons.star_border,
                    color: isFavorite
                        ? Colors.amber
                        : Colors.grey,
                    size: 40,
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}