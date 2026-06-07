import 'package:flutter/material.dart';

class Task23dashboard extends StatefulWidget {
  const Task23dashboard({super.key});

  @override
  State<Task23dashboard> createState() =>
      _Task23dashboardState();
}

class _Task23dashboardState
    extends State<Task23dashboard> {
  String pageName = "Home";

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(pageName),
      ),
      drawer: Drawer(
        child: ListView(
          children: [
            const DrawerHeader(
              child: Center(
                child: Text(
                  "Navigation Drawer",
                  style: TextStyle(fontSize: 20),
                ),
              ),
            ),
            ListTile(
              leading: const Icon(Icons.home),
              title: const Text("Home"),
              onTap: () {
                setState(() {
                  pageName = "Home";
                });
                Navigator.pop(context);
              },
            ),
            ListTile(
              leading: const Icon(Icons.person),
              title: const Text("Profile"),
              onTap: () {
                setState(() {
                  pageName = "Profile";
                });
                Navigator.pop(context);
              },
            ),
            ListTile(
              leading: const Icon(Icons.settings),
              title: const Text("Settings"),
              onTap: () {
                setState(() {
                  pageName = "Settings";
                });
                Navigator.pop(context);
              },
            ),
          ],
        ),
      ),
      body: Center(
        child: Text(
          pageName,
          style: const TextStyle(fontSize: 25),
        ),
      ),
    );
  }
}