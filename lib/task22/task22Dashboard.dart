import 'package:flutter/material.dart';

import 'DetailsScreen.dart';
import 'SettingsScreen.dart';

class Task22dashboard extends StatelessWidget {
  const Task22dashboard({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      initialRoute: '/',
      routes: {
        '/': (context) => const HomeScreen(),
        '/details': (context) => const DetailsScreen(),
        '/settings': (context) => const SettingsScreen(),
      },
    );
  }
}

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Home Screen"),
      ),
      body: Center(
        child: ElevatedButton(
          onPressed: () {
            Navigator.pushNamed(
              context,
              '/details',
              arguments: "Hello From Home Screen",
            );
          },
          child: const Text("Go To Details"),
        ),
      ),
    );
  }
}


