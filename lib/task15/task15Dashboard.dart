import 'package:flutter/material.dart';

class Task15dashboard extends StatelessWidget {
  const Task15dashboard({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Image Asset Demo"),
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            const Text(
              "BoxFit.cover",
              style: TextStyle(fontSize: 18),
            ),
            Container(
              height: 200,
              width: 300,
              color: Colors.grey.shade300,
              child: Image.asset(
                'image.png'
              )
            ),

            const SizedBox(height: 20),

            const Text(
              "BoxFit.contain",
              style: TextStyle(fontSize: 18),
            ),
            Container(
              height: 200,
              width: 300,
              color: Colors.grey.shade300,
              child: Image.asset(
                'image.png',
                fit: BoxFit.contain,
              ),
            ),

            const SizedBox(height: 20),

            const Text(
              "BoxFit.fill",
              style: TextStyle(fontSize: 18),
            ),
            Container(
              height: 200,
              width: 300,
              color: Colors.grey.shade300,
              child: Image.asset(
                'image.png',
                fit: BoxFit.fill,
              ),
            ),
          ],
        ),
      ),
    );
  }
}