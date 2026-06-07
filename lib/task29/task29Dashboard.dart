import 'package:flutter/material.dart';

class Task29dashboard extends StatefulWidget {
  const Task29dashboard({super.key});

  @override
  State<Task29dashboard> createState() =>
      _Task29dashboardState();
}

class _Task29dashboardState
    extends State<Task29dashboard> {

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Stack Overlay"),
      ),
      body: Center(
        child: Stack(
          alignment: Alignment.center,
          children: [
            Image.network(
              "https://picsum.photos/300",
              width: 300,
              height: 300,
              fit: BoxFit.cover,
            ),
            Container(
              width: 300,
              height: 300,
              color: Colors.black.withOpacity(0.4),
            ),
            const Text(
              "Beautiful Image",
              style: TextStyle(
                color: Colors.white,
                fontSize: 22,
              ),
            ),
          ],
        ),
      ),
    );
  }
}