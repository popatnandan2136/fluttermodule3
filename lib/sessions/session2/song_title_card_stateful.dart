import 'package:flutter/material.dart';

class SongTitleCardStateful extends StatefulWidget {
  const SongTitleCardStateful({super.key});

  @override
  State<SongTitleCardStateful> createState() =>
      _SongTitleCardStatefulState();
}

class _SongTitleCardStatefulState
    extends State<SongTitleCardStateful> {

  bool isLiked = false;

  void toggleLike() {
    setState(() {
      isLiked = !isLiked;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      child: ListTile(
        title: Text("Perfect"),
        subtitle: Text("Ed Sheeran"),
        trailing: IconButton(
          onPressed: toggleLike,
          icon: Icon(
            Icons.favorite,
            color: isLiked ? Colors.red : Colors.grey,
          ),
        ),
      ),
    );
  }
}