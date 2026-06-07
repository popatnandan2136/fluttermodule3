import 'package:flutter/material.dart';

class Task24dashboard extends StatefulWidget {
  const Task24dashboard({super.key});

  @override
  State<Task24dashboard> createState() =>
      _Task24dashboardState();
}

class _Task24dashboardState
    extends State<Task24dashboard> {
  int selectedIndex = 0;

  final List<Widget> screens = [
    const Center(
      child: Text(
        "News Screen",
        style: TextStyle(fontSize: 25),
      ),
    ),
    const Center(
      child: Text(
        "Messages Screen",
        style: TextStyle(fontSize: 25),
      ),
    ),
    const Center(
      child: Text(
        "Profile Screen",
        style: TextStyle(fontSize: 25),
      ),
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: screens[selectedIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: selectedIndex,
        onTap: (value) {
          setState(() {
            selectedIndex = value;
          });
        },
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.newspaper),
            label: "News",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.message),
            label: "Messages",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person),
            label: "Profile",
          ),
        ],
      ),
    );
  }
}