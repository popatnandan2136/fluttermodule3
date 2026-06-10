import 'package:flutter/material.dart';

class PlaylistCard extends StatelessWidget {

  final String image;
  final String name;
  final int songs;

  const PlaylistCard({
    super.key,
    required this.image,
    required this.name,
    required this.songs,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      child: ListTile(
        leading: Image.network(image),
        title: Text(name),
        subtitle: Text(
          "$songs Songs",
        ),
      ),
    );
  }
}