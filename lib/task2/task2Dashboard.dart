import 'package:flutter/material.dart';

class Task2dashboard extends StatefulWidget {
  const Task2dashboard({super.key});

  @override
  State<Task2dashboard> createState() => _Task2dashboardState();
}

class _Task2dashboardState extends State<Task2dashboard> {
  int count=0;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Task2")),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          setState(() {
          count++;
          });
        },
        child: const Icon(Icons.add),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.endTop,
      body: Center(child: Text("Count: $count",style: TextStyle(fontSize: 100),)),
    );
  }
}
