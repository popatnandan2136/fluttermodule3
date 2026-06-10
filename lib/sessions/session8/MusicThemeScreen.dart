import 'package:flutter/material.dart';

class MusicThemeScreen extends StatelessWidget {
  const MusicThemeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Material(
      child: Scaffold(
        appBar: AppBar(
          title: const Text("Session 8 - Music Theme"),
        ),
        body: Center(
          child: ElevatedButton(
            onPressed: () {},
            child: const Text("Play Music"),
          ),
        ),
      ),
    );
  }
}