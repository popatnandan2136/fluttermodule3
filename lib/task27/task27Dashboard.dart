import 'package:flutter/material.dart';

class Task27dashboard extends StatefulWidget {
  const Task27dashboard({super.key});

  @override
  State<Task27dashboard> createState() =>
      _Task27dashboardState();
}

class _Task27dashboardState
    extends State<Task27dashboard> {

  List<String> users = [
    "Nandan",
    "Rahul",
    "Priya",
    "Amit",
    "Riya",
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Custom ListTile"),
      ),
      body: ListView.builder(
        itemCount: users.length,
        itemBuilder: (context, index) {
          return Card(
            margin: const EdgeInsets.all(8),
            child: ListTile(
              leading: const Icon(Icons.person),
              title: Text(users[index]),
              trailing: IconButton(
                icon: const Icon(Icons.delete),
                onPressed: () {
                  setState(() {
                    users.removeAt(index);
                  });
                },
              ),
            ),
          );
        },
      ),
    );
  }
}