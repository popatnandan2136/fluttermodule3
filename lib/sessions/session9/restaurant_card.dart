import 'package:flutter/material.dart';

class RestaurantListScreen extends StatelessWidget {
  const RestaurantListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final restaurants = [
      {
        "name": "Pizza Hub",
        "cuisine": "Italian",
        "rating": "4.5"
      },
      {
        "name": "Spice Villa",
        "cuisine": "Indian",
        "rating": "4.3"
      },
      {
        "name": "Burger Point",
        "cuisine": "Fast Food",
        "rating": "4.1"
      },
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text("Restaurant List"),
      ),
      body: ListView.builder(
        itemCount: restaurants.length,
        itemBuilder: (context, index) {
          return RestaurantCard(
            name: restaurants[index]["name"]!,
            cuisine: restaurants[index]["cuisine"]!,
            rating: restaurants[index]["rating"]!,
          );
        },
      ),
    );
  }
}

class RestaurantCard extends StatelessWidget {
  final String name;
  final String cuisine;
  final String rating;

  const RestaurantCard({
    super.key,
    required this.name,
    required this.cuisine,
    required this.rating,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.all(10),
      child: ListTile(
        leading: const CircleAvatar(
          child: Icon(Icons.restaurant),
        ),
        title: Text(name),
        subtitle: Text(cuisine),
        trailing: Text(
          "⭐ $rating",
          style: const TextStyle(
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }
}