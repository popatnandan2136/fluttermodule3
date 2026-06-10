import 'package:flutter/material.dart';

class SpotifyPlaylistScreen extends StatelessWidget {
  const SpotifyPlaylistScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Spotify Playlist"),
      ),
      body: Center(
        child: Container(
          width: 300,
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(20),
            gradient: const LinearGradient(
              colors: [
                Colors.green,
                Colors.greenAccent,
              ],
            ),
            boxShadow: const [
              BoxShadow(
                blurRadius: 8,
                offset: Offset(2, 2),
                color: Colors.black26,
              ),
            ],
          ),
          child: const Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                Icons.music_note,
                size: 50,
                color: Colors.white,
              ),
              SizedBox(height: 10),
              Text(
                "Top Hits",
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                ),
              ),
              SizedBox(height: 5),
              Text(
                "25 Songs",
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 16,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}