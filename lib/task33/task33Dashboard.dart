import 'package:flutter/material.dart';

class Task33dashboard extends StatefulWidget {
  const Task33dashboard({super.key});

  @override
  State<Task33dashboard> createState() =>
      _Task33dashboardState();
}

class _Task33dashboardState
    extends State<Task33dashboard> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Fade In Image"),
      ),
      body: Center(
        child: FadeInImage.assetNetwork(
          placeholder: "loading.gif",
          image: "https://picsum.photos/400",
          width: 300,
          height: 300,
          fit: BoxFit.cover,
        ),
      ),
    );
  }
}