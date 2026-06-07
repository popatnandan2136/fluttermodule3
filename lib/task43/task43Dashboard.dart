import 'package:flutter/material.dart';

class Task43dashboard extends StatefulWidget {
  const Task43dashboard({super.key});

  @override
  State<Task43dashboard> createState() =>
      _Task43dashboardState();
}

class _Task43dashboardState
    extends State<Task43dashboard> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Profile Card"),
      ),
      body: Center(
        child: Card(
          elevation: 5,
          child: Container(
            width: 300,
            padding: const EdgeInsets.all(20),
            child: Column(
              mainAxisSize:
              MainAxisSize.min,
              children: [
                const CircleAvatar(
                  radius: 40,
                  backgroundImage:
                  NetworkImage(
                    "https://picsum.photos/200",
                  ),
                ),
                const SizedBox(height: 10),
                const Text(
                  "Nandan Popat",
                  style: TextStyle(
                    fontSize: 22,
                    fontWeight:
                    FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 10),
                const Text(
                  "Flutter Developer",
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}