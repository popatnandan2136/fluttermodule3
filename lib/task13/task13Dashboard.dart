import 'package:flutter/material.dart';

class Task13dashboard extends StatefulWidget {
  const Task13dashboard({super.key});

  @override
  State<Task13dashboard> createState() => _Task13dashboardState();
}

class _Task13dashboardState extends State<Task13dashboard> {
  String imageUrl = "https://picsum.photos/id/101/400/300";

  void changeImage() {
    setState(() {
      imageUrl = imageUrl == "https://picsum.photos/id/101/400/300"
          ? "https://picsum.photos/id/102/400/300"
          : "https://picsum.photos/id/101/400/300";
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Network Image"),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.network(
              imageUrl,
              width: 300,
              height: 200,
              fit: BoxFit.cover,
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: changeImage,
              child: const Text("Change Image"),
            ),
          ],
        ),
      ),
    );
  }
}