import 'package:flutter/material.dart';

class Task42dashboard extends StatefulWidget {
  const Task42dashboard({super.key});

  @override
  State<Task42dashboard> createState() =>
      _Task42dashboardState();
}

class _Task42dashboardState
    extends State<Task42dashboard> {
  double progress = 0.7;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Progress Bar"),
      ),
      body: Center(
        child: SizedBox(
          width: 300,
          child: Column(
            mainAxisAlignment:
            MainAxisAlignment.center,
            children: [
              LinearProgressIndicator(
                value: progress,
              ),
              const SizedBox(height: 20),
              Text(
                "${(progress * 100).toInt()} %",
              ),
            ],
          ),
        ),
      ),
    );
  }
}