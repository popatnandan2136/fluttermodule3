import 'package:flutter/material.dart';

class Task30dashboard extends StatefulWidget {
  const Task30dashboard({super.key});

  @override
  State<Task30dashboard> createState() =>
      _Task30dashboardState();
}

class _Task30dashboardState
    extends State<Task30dashboard> {

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Profile Page"),
      ),
      body: Column(
        children: [
          Stack(
            clipBehavior: Clip.none,
            children: [
              Container(
                height: 180,
                color: Colors.blue,
              ),
              const Positioned(
                bottom: -50,
                left: 130,
                child: CircleAvatar(
                  radius: 50,
                  backgroundImage:
                  NetworkImage(
                    "https://picsum.photos/200",
                  ),
                ),
              ),
            ],
          ),

          const SizedBox(height: 70),

          const Text(
            "Nandan Popat",
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
            ),
          ),

          const Padding(
            padding: EdgeInsets.all(16),
            child: Text(
              "Flutter Developer",
            ),
          ),
        ],
      ),
    );
  }
}