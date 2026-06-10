import 'package:flutter/material.dart';

class MySimpleRow extends StatelessWidget {
  const MySimpleRow({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Row(
        mainAxisAlignment:
        MainAxisAlignment.spaceEvenly,
        children: const [
          Icon(Icons.favorite),
          Icon(Icons.share),
          Icon(Icons.comment),
        ],
      ),
    );
  }
}