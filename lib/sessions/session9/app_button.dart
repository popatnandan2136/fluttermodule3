import 'package:flutter/material.dart';

class AppButton extends StatelessWidget {

  final String text;
  final Color color;
  final VoidCallback onPressed;

  const AppButton({
    super.key,
    required this.text,
    required this.color,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      style: ElevatedButton.styleFrom(
        backgroundColor: color,
      ),
      onPressed: onPressed,
      child: Text(text),
    );
  }
}