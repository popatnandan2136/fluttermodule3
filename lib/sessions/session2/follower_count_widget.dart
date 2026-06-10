import 'package:flutter/material.dart';

class FollowerCountWidget extends StatefulWidget {
  const FollowerCountWidget({super.key});

  @override
  State<FollowerCountWidget> createState() =>
      _FollowerCountWidgetState();
}

class _FollowerCountWidgetState
    extends State<FollowerCountWidget> {

  int followers = 1200;

  void increaseFollowers() {
    setState(() {
      followers += 1000;
    });

    if (followers >= 10000) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("Milestone reached!"),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text("${followers / 1000}K"),
        ElevatedButton(
          onPressed: increaseFollowers,
          child: Text("Follow"),
        )
      ],
    );
  }
}