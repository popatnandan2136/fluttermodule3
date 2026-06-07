import 'package:flutter/material.dart';

class Task21dashboard extends StatefulWidget {
  const Task21dashboard({super.key});

  @override
  State<Task21dashboard> createState() =>
      _Task21dashboardState();
}

class _Task21dashboardState
    extends State<Task21dashboard> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("First Screen"),
      ),
      body: Center(
        child: ElevatedButton(
          onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) =>
                const SecondScreen(),
              ),
            );
          },
          child: const Text(
            "Go To Second Screen",
          ),
        ),
      ),
    );
  }
}

class SecondScreen extends StatelessWidget {
  const SecondScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Second Screen"),
      ),
      body: const Center(
        child: Text(
          "Welcome To Second Screen",
        ),
      ),
    );
  }
}