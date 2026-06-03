import 'package:flutter/material.dart';
import 'package:fluttermodule3/task1/task1Dashboard.dart';
import 'package:fluttermodule3/task2/task2Dashboard.dart';
import 'package:fluttermodule3/task3/task3Dashboard.dart';
import 'package:fluttermodule3/task4/loginScreen.dart';
import 'package:fluttermodule3/task5/task5Dashboard.dart';
import 'package:fluttermodule3/task6/task6Dashboard.dart';
import 'package:fluttermodule3/task7/task7Dashboard.dart';
import 'package:fluttermodule3/task8/task8Dashboard.dart';

class Dashboard extends StatefulWidget {
  const Dashboard({super.key});

  @override
  State<Dashboard> createState() => _DashboardState();
}

class _DashboardState extends State<Dashboard> {
  final List<Map<String, dynamic>> tasks = [
    {
      'title': 'Task 1',
      'screen': const Task1dashboard(), // Replace with your actual Widget class
    },
    {
      'title': 'Task 2',
      'screen': Task2dashboard(), // Replace with your actual Widget class
    },
    {
      'title': 'Task 3',
      'screen': const Task3dashboard(), // Replace with your actual Widget class
    },
    {
      'title': 'Task 4',
      'screen': const Loginscreen(),
    },
    {
      'title': 'Task 5',
      'screen': const Task5dashboard(),
    },
    {
      'title': 'Task 6',
      'screen': const Task6dashboard(),
    },
    {
      'title': 'Task 7',
      'screen': const Task7dashboard(), // Replace with your actual Widget class
    },
    {
      'title': 'Task 8',
      'screen': Task8dashboard(), // Replace with your actual Widget class
    },
    // {
    //   'title': 'Task 9',
    //   'screen': const Task9dashboard(), // Replace with your actual Widget class
    // },
    // {
    //   'title': 'Task 10',
    //   'screen': const Task10dashboard(),
    // },
    // {
    //   'title': 'Task 11',
    //   'screen': const Task11dashboard(),
    // },
    // {
    //   'title': 'Task 12',
    //   'screen': const Task12dashboard(),
    // },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Task Navigation Grid")),
      body: Padding(
        padding: const EdgeInsets.all(12.0),
        child: GridView.builder(
          // Displays exactly 3 items per row
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 3,
            crossAxisSpacing: 10,
            mainAxisSpacing: 10,
            childAspectRatio: 2.2, // Controls the width-to-height shape of the button
          ),
          itemCount: tasks.length,
          itemBuilder: (context, index) {
            final task = tasks[index];

            return ElevatedButton(
              style: ElevatedButton.styleFrom(
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
                padding: const EdgeInsets.symmetric(horizontal: 4),
              ),
              onPressed: () {
                // Navigates directly to the specific dashboard linked to this item
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => task['screen']),
                );
              },
              child: Text(
                task['title'],
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}

