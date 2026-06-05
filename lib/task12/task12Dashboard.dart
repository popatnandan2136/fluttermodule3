import 'package:flutter/material.dart';

class Task12dashboard extends StatefulWidget {
  const Task12dashboard({super.key});

  @override
  State<Task12dashboard> createState() => _Task12dashboardState();
}

class _Task12dashboardState extends State<Task12dashboard> {
  bool isOn = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: isOn ? Colors.lightBlue : Colors.white,
      appBar: AppBar(
        title: const Text("Toggle Background Color"),
      ),
      body: Center(
        child: Switch(
          value: isOn,
          onChanged: (value) {
            setState(() {
              isOn = value;
            });
          },
        ),
      ),
    );
  }
}