import 'package:flutter/material.dart';

class LikeButton extends StatefulWidget {
  const LikeButton({super.key});

  @override
  State<LikeButton> createState() =>
      _LikeButtonState();
}

class _LikeButtonState
    extends State<LikeButton> {

  int likes = 0;
  bool liked = false;

  void updateLike() {
    setState(() {
      likes++;
      liked = true;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        IconButton(
          onPressed: updateLike,
          icon: Icon(
            Icons.favorite,
            color: liked
                ? Colors.red
                : Colors.grey,
          ),
        ),
        Text("$likes")
      ],
    );
  }
}