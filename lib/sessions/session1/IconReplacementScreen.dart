import 'package:flutter/material.dart';

class IconReplacementScreen extends StatelessWidget {
  const IconReplacementScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Session 1 - Icon Replacement"),
      ),
      body: const Center(
        child: Icon(
          Icons.favorite,
          color: Colors.red,
          size: 100,
        ),
      ),
    );
  }
}