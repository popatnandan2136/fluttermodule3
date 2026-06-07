import 'package:flutter/material.dart';

class Task44dashboard extends StatefulWidget {
  const Task44dashboard({super.key});

  @override
  State<Task44dashboard> createState() =>
      _Task44dashboardState();
}

class _Task44dashboardState
    extends State<Task44dashboard> {
  bool isOnline = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Avatar Badge"),
      ),
      body: Center(
        child: Stack(
          children: [
            const CircleAvatar(
              radius: 50,
              backgroundImage:
              NetworkImage(
                "https://picsum.photos/200",
              ),
            ),
            Positioned(
              bottom: 5,
              right: 5,
              child: Container(
                width: 20,
                height: 20,
                decoration: BoxDecoration(
                  color: isOnline
                      ? Colors.green
                      : Colors.red,
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: Colors.white,
                    width: 2,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}