import 'package:flutter/material.dart';
import 'app_button.dart';

class AppButtonScreen extends StatelessWidget {
  const AppButtonScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Session 9 - App Button"),
      ),
      body: Center(
        child: AppButton(
          text: "Submit",
          color: Colors.blue,
          onPressed: () {},
        ),
      ),
    );
  }
}