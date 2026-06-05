import 'package:flutter/material.dart';

class Task11dashboard extends StatefulWidget {
  const Task11dashboard({super.key});

  @override
  State<Task11dashboard> createState() => _Task11dashboardState();
}

class _Task11dashboardState extends State<Task11dashboard> {
  int count = 0;

  void increment() {
    setState(() {
      count++;
    });
  }

  void decrement() {
    setState(() {
      count--;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Counter App"),
      ),
      body: Center(
        child: Text(
          "$count",
          style: const TextStyle(
            fontSize: 40,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      floatingActionButton: Row(
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          FloatingActionButton(
            onPressed: decrement,
            heroTag: "decrement",
            child: const Icon(Icons.remove),
          ),
          const SizedBox(width: 10),
          FloatingActionButton(
            onPressed: increment,
            heroTag: "increment",
            child: const Icon(Icons.add),
          ),
        ],
      ),
    );
  }
}
