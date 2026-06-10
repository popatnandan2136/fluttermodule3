import 'package:flutter/material.dart';

class Extra2 extends StatefulWidget {
  const Extra2({super.key});

  @override
  State<Extra2> createState() => _Extra2State();
}

class _Extra2State extends State<Extra2> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          Expanded(
              flex:4,
              child: Container(
                height: 100,
                color: Colors.green,
              )),
          Expanded(
              flex:1,
              child: Container(
                height: 10,
                color: Colors.yellowAccent,
              )),
        ],
      ),
    );
  }
}
