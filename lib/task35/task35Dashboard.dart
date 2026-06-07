import 'package:flutter/material.dart';

class Task35dashboard extends StatefulWidget {
  const Task35dashboard({super.key});

  @override
  State<Task35dashboard> createState() =>
      _Task35dashboardState();
}

class _Task35dashboardState
    extends State<Task35dashboard> {
  bool animate = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Pulse Button"),
      ),
      body: Center(
        child: GestureDetector(
          onTap: () {
            setState(() {
              animate = !animate;
            });
          },
          child: TweenAnimationBuilder(
            tween: Tween<double>(
              begin: 100,
              end: animate ? 140 : 100,
            ),
            duration:
            const Duration(milliseconds: 600),
            builder:
                (context, value, child) {
              return Container(
                width: value,
                height: value,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: Colors.blue,
                  borderRadius:
                  BorderRadius.circular(12),
                ),
                child: const Text(
                  "Tap",
                  style: TextStyle(
                    color: Colors.white,
                  ),
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}