import 'package:flutter/material.dart';

class Task20dashboard extends StatefulWidget {
  const Task20dashboard({super.key});

  @override
  State<Task20dashboard> createState() => _Task20dashboardState();
}

class _Task20dashboardState extends State<Task20dashboard> {
  final TextEditingController taskController =
  TextEditingController();

  List<Map<String, dynamic>> tasks = [];

  void addTask() {
    if (taskController.text.isNotEmpty) {
      setState(() {
        tasks.add({
          "title": taskController.text,
          "completed": false,
        });
      });

      taskController.clear();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Task Manager"),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              controller: taskController,
              decoration: const InputDecoration(
                labelText: "Enter Task",
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 10),

            ElevatedButton(
              onPressed: addTask,
              child: const Text("Add Task"),
            ),

            const SizedBox(height: 10),

            Expanded(
              child: ListView.builder(
                itemCount: tasks.length,
                itemBuilder: (context, index) {
                  return CheckboxListTile(
                    title: Text(tasks[index]["title"]),
                    value: tasks[index]["completed"],
                    onChanged: (value) {
                      setState(() {
                        tasks[index]["completed"] = value!;
                      });
                    },
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}