import 'package:flutter/material.dart';

class Task8dashboard extends StatefulWidget {
  const Task8dashboard({super.key});

  @override
  State<Task8dashboard> createState() => _Task8dashboardState();
}

class _Task8dashboardState extends State<Task8dashboard> {
  final List<String> names = [
    "nandan",
    "yash",
    "darshan",
    "sneh"
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Task8")),
      body: ListView.builder(
          itemCount:names.length,
          itemBuilder: (context, index){
            return
                ListTile(
                  title: Text(names[index]),
                  onTap: (){
                    print("${names[index]} taped");
                  },
                );
          },
      ),
    );
  }
}
