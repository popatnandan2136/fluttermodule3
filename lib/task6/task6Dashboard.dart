import 'package:flutter/material.dart';

class Task6dashboard extends StatefulWidget {
  const Task6dashboard({super.key});

  @override
  State<Task6dashboard> createState() => _Task6dashboardState();
}

class _Task6dashboardState extends State<Task6dashboard> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Task5")),
      body: Container(
        child: Padding(
          padding: EdgeInsets.all(20),
          child: Row(
            children: [
              CircleAvatar(backgroundImage: AssetImage("assets/user.png"),radius: 40,),
              Row(
                children: [
                  Center(
                    child: Column(
                      children: [
                        SizedBox(height: 20 ,width: 10,),
                        Text("Nandan",style: TextStyle(fontWeight: FontWeight.bold),),
                        Text("Flutter Developer",style: TextStyle(color: Colors.grey),),
                      ],
                    ),
                  )
                ],
              )
            ],
          ),
        ),
        color: Colors.lightBlueAccent,
        width: MediaQuery.of(context).size.width,
        height: 100,
      ),
    );
  }
}
