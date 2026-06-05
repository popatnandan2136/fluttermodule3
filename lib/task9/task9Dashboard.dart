import 'package:flutter/material.dart';

class Task9dashboard extends StatefulWidget {
  const Task9dashboard({super.key});

  @override
  State<Task9dashboard> createState() => _Task9dashboardState();
}

class _Task9dashboardState extends State<Task9dashboard> {
  String display = "0";

  void onButtonPressed(String value) {
    setState(() {
      if (value == "C") {
        display = "0";
      } else if (value == "=") {
        try {
          List<String> parts;

          if (display.contains("+")) {
            parts = display.split("+");
            display =
                (double.parse(parts[0]) + double.parse(parts[1])).toString();
          } else if (display.contains("-")) {
            parts = display.split("-");
            display =
                (double.parse(parts[0]) - double.parse(parts[1])).toString();
          } else if (display.contains("*")) {
            parts = display.split("*");
            display =
                (double.parse(parts[0]) * double.parse(parts[1])).toString();
          } else if (display.contains("/")) {
            parts = display.split("/");
            display =
                (double.parse(parts[0]) / double.parse(parts[1])).toString();
          }
        } catch (e) {
          display = "Error";
        }
      } else {
        if (display == "0") {
          display = value;
        } else {
          display += value;
        }
      }
    });
  }

  Widget calcButton(String text) {
    return Expanded(
      child: Padding(
        padding: const EdgeInsets.all(4),
        child: ElevatedButton(
          onPressed: () => onButtonPressed(text),
          child: Text(
            text,
            style: const TextStyle(fontSize: 22),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Calculator"),
      ),
      body: Column(
        children: [
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(20),
            alignment: Alignment.centerRight,
            child: Text(
              display,
              style: const TextStyle(
                fontSize: 36,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),

          Row(
            children: [
              calcButton("7"),
              calcButton("8"),
              calcButton("9"),
              calcButton("/"),
            ],
          ),
          Row(
            children: [
              calcButton("4"),
              calcButton("5"),
              calcButton("6"),
              calcButton("*"),
            ],
          ),
          Row(
            children: [
              calcButton("1"),
              calcButton("2"),
              calcButton("3"),
              calcButton("-"),
            ],
          ),
          Row(
            children: [
              calcButton("C"),
              calcButton("0"),
              calcButton("="),
              calcButton("+"),
            ],
          ),
        ],
      ),
    );
  }
}
