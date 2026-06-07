import 'package:flutter/material.dart';

class Task31dashboard extends StatefulWidget {
  const Task31dashboard({super.key});

  @override
  State<Task31dashboard> createState() =>
      _Task31dashboardState();
}

class _Task31dashboardState
    extends State<Task31dashboard> {

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Card UI"),
      ),
      body: Center(
        child: Stack(
          children: [
            Card(
              elevation: 5,
              child: Container(
                width: 250,
                height: 150,
                alignment: Alignment.center,
                child: const Text(
                  "Product Card",
                ),
              ),
            ),

            Positioned(
              bottom: 10,
              right: 10,
              child: FloatingActionButton(
                mini: true,
                onPressed: () {},
                child: const Icon(
                  Icons.add,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}