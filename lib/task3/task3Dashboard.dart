import 'package:flutter/material.dart';

class Task3dashboard extends StatefulWidget {
  const Task3dashboard({super.key});

  @override
  State<Task3dashboard> createState() => _Task3dashboardState();
}

class _Task3dashboardState extends State<Task3dashboard> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Task3")),
      body: SingleChildScrollView(
        child: Center(
          child: Column(
            children: [
              Text(
                "Hello, Flutter! Check My Font Size And Color Also",
                style: TextStyle(color: Colors.pinkAccent, fontSize: 50),
              ),
              SizedBox(height: 20),
              Text(
                "Hello, Flutter! Check My Font Size And Color Also",
                style: TextStyle(color: Colors.greenAccent, fontSize: 100),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
