import 'package:flutter/material.dart';

class Task41dashboard extends StatefulWidget {
  const Task41dashboard({super.key});

  @override
  State<Task41dashboard> createState() =>
      _Task41dashboardState();
}

class _Task41dashboardState
    extends State<Task41dashboard> {
  int rating = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Rating Widget"),
      ),
      body: Center(
        child: Row(
          mainAxisAlignment:
          MainAxisAlignment.center,
          children: List.generate(
            5,
                (index) => IconButton(
              onPressed: () {
                setState(() {
                  rating = index + 1;
                });
              },
              icon: Icon(
                Icons.star,
                color: index < rating
                    ? Colors.amber
                    : Colors.grey,
              ),
            ),
          ),
        ),
      ),
    );
  }
}