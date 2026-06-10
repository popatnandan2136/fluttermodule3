import 'package:flutter/material.dart';

class WidgetOrderScreen extends StatelessWidget {
  const WidgetOrderScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Session 1 - Widget Order"),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            ElevatedButton(
              onPressed: () {},
              child: const Text("Button"),
            ),
            const SizedBox(height: 20),
            const Text(
              "Text Below Button",
              style: TextStyle(fontSize: 18),
            ),
          ],
        ),
      ),
    );
  }
}