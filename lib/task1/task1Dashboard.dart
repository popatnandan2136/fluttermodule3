import 'package:flutter/material.dart';

class Task1dashboard extends StatefulWidget {
  const Task1dashboard({super.key});

  @override
  State<Task1dashboard> createState() => _Task1dashboardState();
}

class _Task1dashboardState extends State<Task1dashboard> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Task1"),),
      body: Center(child: Text("Hello, Flutter!",style: TextStyle(color:Colors.pinkAccent,fontSize: 100),)),
    );
  }
}
