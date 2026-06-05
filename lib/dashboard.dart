import 'package:flutter/material.dart';
import 'package:fluttermodule3/task1/task1Dashboard.dart';
import 'package:fluttermodule3/task10/task10Dashboard.dart';
import 'package:fluttermodule3/task11/task11Dashboard.dart';
import 'package:fluttermodule3/task12/task12Dashboard.dart';
import 'package:fluttermodule3/task13/task13Dashboard.dart';
import 'package:fluttermodule3/task14/task14Dashboard.dart';
import 'package:fluttermodule3/task15/task15Dashboard.dart';
import 'package:fluttermodule3/task16/task16Dashboard.dart';
import 'package:fluttermodule3/task17/task17Dashboard.dart';
import 'package:fluttermodule3/task18/task18Dashboard.dart';
import 'package:fluttermodule3/task19/task19Dashboard.dart';
import 'package:fluttermodule3/task2/task2Dashboard.dart';
import 'package:fluttermodule3/task20/task20Dashboard.dart';
import 'package:fluttermodule3/task3/task3Dashboard.dart';
import 'package:fluttermodule3/task4/loginScreen.dart';
import 'package:fluttermodule3/task5/task5Dashboard.dart';
import 'package:fluttermodule3/task6/task6Dashboard.dart';
import 'package:fluttermodule3/task7/task7Dashboard.dart';
import 'package:fluttermodule3/task8/task8Dashboard.dart';
import 'package:fluttermodule3/task9/task9Dashboard.dart';

class Dashboard extends StatefulWidget {
  const Dashboard({super.key});

  @override
  State<Dashboard> createState() => _DashboardState();
}

class _DashboardState extends State<Dashboard> {
  final List<Map<String, dynamic>> tasks = [
    {
      'title': 'Task 1',
      'screen': const Task1dashboard(), 
    },
    {
      'title': 'Task 2',
      'screen': Task2dashboard(), 
    },
    {
      'title': 'Task 3',
      'screen': const Task3dashboard(), 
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
      'screen': const Task7dashboard(), 
    },
    {
      'title': 'Task 8',
      'screen': Task8dashboard(), 
    },
    {
      'title': 'Task 9',
      'screen': const Task9dashboard(), 
    },
    {
      'title': 'Task 10',
      'screen': const Task10dashboard(),
    },
    {
      'title': 'Task 11',
      'screen': const Task11dashboard(),
    },
    {
      'title': 'Task 12',
      'screen': const Task12dashboard(),
    },
    {
      'title': 'Task 13',
      'screen': const Task13dashboard(), 
    },
    {
      'title': 'Task 14',
      'screen': Task14dashboard(), 
    },
    {
      'title': 'Task 15',
      'screen': const Task15dashboard(), 
    },
    {
      'title': 'Task 16',
      'screen': const Task16dashboard(),
    },
    {
      'title': 'Task 17',
      'screen': const Task17dashboard(),
    },
    {
      'title': 'Task 18',
      'screen': const Task18dashboard(),
    },
    {
      'title': 'Task 19',
      'screen': const Task19dashboard(), 
    },
    {
      'title': 'Task 20',
      'screen': Task20dashboard(), 
    },
    // {
    //   'title': 'Task 21',
    //   'screen': const Task21dashboard(), 
    // },
    // {
    //   'title': 'Task 22',
    //   'screen': const Task22dashboard(),
    // },
    // {
    //   'title': 'Task 23',
    //   'screen': const Task23dashboard(),
    // },
    // {
    //   'title': 'Task 24',
    //   'screen': const Task24dashboard(),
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
            childAspectRatio: 2.2,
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

