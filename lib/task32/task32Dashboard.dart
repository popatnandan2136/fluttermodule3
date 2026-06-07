import 'package:flutter/material.dart';

class Task32dashboard extends StatefulWidget {
  const Task32dashboard({super.key});

  @override
  State<Task32dashboard> createState() =>
      _Task32dashboardState();
}

class _Task32dashboardState
    extends State<Task32dashboard> {

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Custom Button"),
      ),
      body: Center(
        child: Stack(
          clipBehavior: Clip.none,
          children: [
            Container(
              width: 180,
              height: 80,
              decoration: BoxDecoration(
                color: Colors.blue,
                borderRadius:
                BorderRadius.circular(12),
              ),
              alignment: Alignment.center,
              child: const Padding(
                padding: EdgeInsets.only(top: 20),
                child: Text(
                  "Upload",
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 18,
                  ),
                ),
              ),
            ),

            const Positioned(
              top: -20,
              left: 70,
              child: CircleAvatar(
                radius: 25,
                child: Icon(
                  Icons.upload,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}