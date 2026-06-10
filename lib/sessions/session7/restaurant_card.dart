import 'package:flutter/material.dart';

class RestaurantCard extends StatelessWidget {
  const RestaurantCard({super.key});

  @override
  Widget build(BuildContext context) {

    double width =
        MediaQuery.of(context).size.width * 0.9;

    return Container(
      width: width,
      padding: const EdgeInsets.all(12),
      child: Column(
        children: [
          Image.network(
            "https://picsum.photos/300",
          ),
          const Text("Pizza Hub"),
          const Text("4.5 ★"),
        ],
      ),
    );
  }
}