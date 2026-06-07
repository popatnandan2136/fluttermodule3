import 'package:flutter/material.dart';

class CustomButtonDashboard
    extends StatelessWidget {
  const CustomButtonDashboard(
      {super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title:
        const Text("Custom Button"),
      ),
      body: Center(
        child: GestureDetector(
          onTap: () {
            ScaffoldMessenger.of(context)
                .showSnackBar(
              const SnackBar(
                content:
                Text("Button Clicked"),
              ),
            );
          },
          child: Container(
            padding:
            const EdgeInsets.symmetric(
              horizontal: 30,
              vertical: 15,
            ),
            decoration: BoxDecoration(
              color: Colors.blue,
              borderRadius:
              BorderRadius.circular(
                10,
              ),
            ),
            child: const Text(
              "Submit",
              style: TextStyle(
                color: Colors.white,
                fontSize: 18,
              ),
            ),
          ),
        ),
      ),
    );
  }
}