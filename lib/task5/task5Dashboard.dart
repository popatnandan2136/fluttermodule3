import 'package:flutter/material.dart';

class Task5dashboard extends StatefulWidget {
  const Task5dashboard({super.key});

  @override
  State<Task5dashboard> createState() => _Task5dashboardState();
}

class _Task5dashboardState extends State<Task5dashboard> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Task5")),
      body: Row(
        children: [
          Expanded(
            flex: 1,
            child: Container(
              color: Colors.red,
            ),
          ),
          Expanded(
            flex: 2,
            child: Container(
              color: Colors.greenAccent,
            ),
          ),
          Expanded(
            flex: 3,
            child: Container(
              color: Colors.pink,
            ),
          )
        ],
      ),
    );
  }
}
