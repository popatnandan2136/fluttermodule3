import 'package:flutter/material.dart';

class Task4dashboard extends StatefulWidget {
  const Task4dashboard({super.key});

  @override
  State<Task4dashboard> createState() => _Task4dashboardState();
}

class _Task4dashboardState extends State<Task4dashboard> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Task3")),
      body: Center(child: Column(children: [Text("Login SuccessFully")])),
    );
  }
}
