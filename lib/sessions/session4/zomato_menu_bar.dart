import 'package:flutter/material.dart';

class ZomatoMenuScreen extends StatelessWidget {
  const ZomatoMenuScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Zomato Menu Bar"),
      ),
      body: Center(
        child: Container(
          padding: const EdgeInsets.all(12),
          margin: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: Colors.red.shade50,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: const [
              Text(
                "Home",
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
              Text(
                "Orders",
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
              Text(
                "Offers",
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
              Text(
                "Profile",
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
            ],
          ),
        ),
      ),
    );
  }
}