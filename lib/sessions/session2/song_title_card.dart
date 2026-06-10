import 'package:flutter/material.dart';

class SongTitleCard extends StatelessWidget {
  const SongTitleCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Card(
      child: ListTile(
        title: Text("Perfect"),
        subtitle: Text("Ed Sheeran"),
      ),
    );
  }
}