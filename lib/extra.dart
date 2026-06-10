import 'package:flutter/material.dart';

class Extra extends StatefulWidget {
  const Extra({super.key});

  @override
  State<Extra> createState() => _ExtraState();
}

class _ExtraState extends State<Extra> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          Positioned(
            top: 20,
            left: 20,
            child: ElevatedButton(onPressed: () {}, child: Text("1")),
          ),
          Positioned(
            top: 20,
            right: 20,
            child: ElevatedButton(onPressed: () {}, child: Text("2")),
          ),
          Positioned(
            bottom: 20,
            left: 20,
            right: 20,
            child: ElevatedButton(onPressed: () {}, child: Text("3")),
          ),
        ],
      ),
    );
  }
}
