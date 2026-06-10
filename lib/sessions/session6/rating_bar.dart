import 'package:flutter/material.dart';

class RatingBarWidget extends StatefulWidget {
  const RatingBarWidget({super.key});

  @override
  State<RatingBarWidget> createState() =>
      _RatingBarWidgetState();
}

class _RatingBarWidgetState
    extends State<RatingBarWidget> {

  int rating = 0;

  void updateRating(int value) {
    setState(() {
      rating = value;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      children: List.generate(
        5,
            (index) => IconButton(
          onPressed: () =>
              updateRating(index + 1),
          icon: Icon(
            Icons.star,
            color: index < rating
                ? Colors.amber
                : Colors.grey,
          ),
        ),
      ),
    );
  }
}