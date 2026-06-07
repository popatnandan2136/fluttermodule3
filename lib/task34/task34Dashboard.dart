import 'package:flutter/material.dart';

class Task34dashboard extends StatefulWidget {
  const Task34dashboard({super.key});

  @override
  State<Task34dashboard> createState() =>
      _Task34dashboardState();
}

class _Task34dashboardState
    extends State<Task34dashboard> {
  bool isExpanded = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Animated Container"),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment:
          MainAxisAlignment.center,
          children: [
            ElevatedButton(
              onPressed: () {
                setState(() {
                  isExpanded = !isExpanded;
                });
              },
              child: const Text(
                "Expand / Collapse",
              ),
            ),

            const SizedBox(height: 20),

            AnimatedContainer(
              duration:
              const Duration(seconds: 1),
              width: 250,
              height:
              isExpanded ? 200 : 80,
              color: Colors.blue,
              alignment: Alignment.center,
              child: const Text(
                "Animated Content",
                style: TextStyle(
                  color: Colors.white,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}