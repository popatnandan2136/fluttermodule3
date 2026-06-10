import 'package:flutter/material.dart';

class ChatBubbleScreen extends StatelessWidget {
  const ChatBubbleScreen({super.key});

  @override
  Widget build(BuildContext context) {
    double bubbleWidth =
        MediaQuery.of(context).size.width * 0.8;

    return Scaffold(
      appBar: AppBar(
        title: const Text("WhatsApp Chat Bubble"),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Align(
          alignment: Alignment.centerLeft,
          child: Container(
            width: bubbleWidth,
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: Colors.green.shade100,
              borderRadius: BorderRadius.circular(12),
            ),
            child: const Text(
              "Hello Flutter! This chat bubble uses MediaQuery and never exceeds 80% of the screen width.",
              style: TextStyle(fontSize: 16),
            ),
          ),
        ),
      ),
    );
  }
}