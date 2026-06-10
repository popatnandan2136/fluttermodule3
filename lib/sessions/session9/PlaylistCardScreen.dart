import 'package:flutter/material.dart';
import 'playlist_card.dart';

class PlaylistCardScreen extends StatelessWidget {
  const PlaylistCardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Session 9 - Playlist Card"),
      ),
      body: const Center(
        child: PlaylistCard(
          image: "https://picsum.photos/200",
          name: "Top Hits",
          songs: 25,
        ),
      ),
    );
  }
}