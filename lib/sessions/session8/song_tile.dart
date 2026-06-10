import 'package:flutter/material.dart';

class SongTile extends StatelessWidget {
  final String songName;

  const SongTile({
    super.key,
    required this.songName,
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
      title: Text(songName),
    );
  }
}