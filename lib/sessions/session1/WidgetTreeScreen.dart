import 'package:flutter/material.dart';

class WidgetTreeScreen extends StatelessWidget {
  const WidgetTreeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Session 1 - Widget Tree"),
      ),
      body: const Padding(
        padding: EdgeInsets.all(16),
        child: Text(
          '''
MaterialApp
 └── Scaffold
      └── AppBar
      └── Center
           └── Column
                ├── Icon
                ├── Text
                └── ElevatedButton
''',
          style: TextStyle(fontSize: 18),
        ),
      ),
    );
  }
}