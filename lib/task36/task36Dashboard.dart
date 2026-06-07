import 'package:flutter/material.dart';

class Task36dashboard extends StatefulWidget {
  const Task36dashboard({super.key});

  @override
  State<Task36dashboard> createState() =>
      _Task36dashboardState();
}

class _Task36dashboardState
    extends State<Task36dashboard> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Screen 1"),
      ),
      body: Center(
        child: ElevatedButton(
          onPressed: () {
            Navigator.push(
              context,
              PageRouteBuilder(
                transitionDuration:
                const Duration(
                    milliseconds: 500),
                pageBuilder:
                    (context, animation,
                    secondaryAnimation) {
                  return const SecondScreen();
                },
                transitionsBuilder:
                    (context, animation,
                    secondaryAnimation,
                    child) {
                  const begin =
                  Offset(1.0, 0.0);
                  const end = Offset.zero;

                  final tween = Tween(
                    begin: begin,
                    end: end,
                  );

                  return SlideTransition(
                    position:
                    animation.drive(tween),
                    child: child,
                  );
                },
              ),
            );
          },
          child: const Text(
            "Go To Next Screen",
          ),
        ),
      ),
    );
  }
}

class SecondScreen extends StatelessWidget {
  const SecondScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Screen 2"),
      ),
      body: const Center(
        child: Text(
          "Slide Transition Success",
          style: TextStyle(fontSize: 22),
        ),
      ),
    );
  }
}