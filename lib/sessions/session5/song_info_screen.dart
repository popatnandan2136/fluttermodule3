import 'package:flutter/material.dart';

class SongInfoScreen extends StatelessWidget {
  const SongInfoScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Song Info"),
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [

            Image.asset(
              "assets/images/logo.png",
              height: 150,
            ),

            const Text(
              "Perfect",
              style: TextStyle(
                fontSize: 28,
                color: Colors.black,
              ),
            ),

            const Text(
              "Ed Sheeran",
              style: TextStyle(
                fontSize: 18,
                color: Colors.grey,
              ),
            ),

            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.green,
              ),
              onPressed: () {},
              child: const Text(
                "Play Now",
                style: TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),

            const Icon(
              Icons.favorite,
              color: Colors.red,
              size: 40,
            ),

            Image.network(
              "https://picsum.photos/200",
            ),
          ],
        ),
      ),
    );
  }
}