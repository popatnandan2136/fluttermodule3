import 'package:flutter/material.dart';

class SecondScreen extends StatelessWidget {
  const SecondScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Screen 2"),
      ),
      body: const Center(
        child: Text(
          "Slide Transition Success",
          style: TextStyle(fontSize: 22),
        ),
      ),
    );
  }
}
