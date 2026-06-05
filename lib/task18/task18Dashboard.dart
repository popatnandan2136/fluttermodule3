import 'package:flutter/material.dart';

class Task18dashboard extends StatefulWidget {
  const Task18dashboard({super.key});

  @override
  State<Task18dashboard> createState() => _Task18dashboardState();
}

class _Task18dashboardState extends State<Task18dashboard> {
  final TextEditingController nameController = TextEditingController();
  final TextEditingController commentController = TextEditingController();

  String selectedCategory = "General";

  List<String> categories = [
    "General",
    "Bug Report",
    "Suggestion",
    "Complaint",
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Feedback Form"),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              controller: nameController,
              decoration: const InputDecoration(
                labelText: "Name",
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 15),

            DropdownButtonFormField(
              value: selectedCategory,
              decoration: const InputDecoration(
                labelText: "Feedback Category",
                border: OutlineInputBorder(),
              ),
              items: categories.map((category) {
                return DropdownMenuItem(
                  value: category,
                  child: Text(category),
                );
              }).toList(),
              onChanged: (value) {
                setState(() {
                  selectedCategory = value!;
                });
              },
            ),

            const SizedBox(height: 15),

            TextField(
              controller: commentController,
              maxLines: 4,
              decoration: const InputDecoration(
                labelText: "Comments",
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 20),

            ElevatedButton(
              onPressed: () {
                print("Name: ${nameController.text}");
                print("Category: $selectedCategory");
                print("Comments: ${commentController.text}");

                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text("Feedback Submitted"),
                  ),
                );
              },
              child: const Text("Submit"),
            ),
          ],
        ),
      ),
    );
  }
}