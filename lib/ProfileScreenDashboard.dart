import 'package:flutter/material.dart';

class ProfileScreenDashboard
    extends StatelessWidget {
  const ProfileScreenDashboard(
      {super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar:
      AppBar(title: const Text("Profile")),
      body: Padding(
        padding:
        const EdgeInsets.all(16),
        child: Column(
          children: [
            Row(
              children: [
                const CircleAvatar(
                  radius: 40,
                  backgroundImage:
                  NetworkImage(
                    "https://picsum.photos/200",
                  ),
                ),
                const SizedBox(width: 20),
                Column(
                  crossAxisAlignment:
                  CrossAxisAlignment.start,
                  children: const [
                    Text(
                      "Nandan Popat",
                      style: TextStyle(
                        fontSize: 22,
                        fontWeight:
                        FontWeight.bold,
                      ),
                    ),
                    Text(
                        "Flutter Developer"),
                  ],
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}