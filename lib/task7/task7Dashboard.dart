import 'package:flutter/material.dart';

class Task7dashboard extends StatefulWidget {
  const Task7dashboard({super.key});

  @override
  State<Task7dashboard> createState() => _Task7dashboardState();
}

class _Task7dashboardState extends State<Task7dashboard> {
  final List<String> imgURLs = [
    'https://picsum.photos/id/101/300/300',
    'https://picsum.photos/id/102/300/300',
    'https://picsum.photos/id/103/300/300',
    'https://picsum.photos/id/104/300/300',
    'https://picsum.photos/id/112/300/300',
    'https://picsum.photos/id/106/300/300',
    'https://picsum.photos/id/107/300/300',
    'https://picsum.photos/id/108/300/300',
    'https://picsum.photos/id/109/300/300',
    'https://picsum.photos/id/110/300/300',
    'https://picsum.photos/id/111/300/300',
    'https://picsum.photos/id/112/300/300',
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Task7")),
      body: GridView.builder(
        padding: EdgeInsets.all(20),
        itemCount: imgURLs.length,
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 4,
          crossAxisSpacing: 8,
          mainAxisSpacing: 8,
        ),
        itemBuilder: (context,index){
          return ClipRRect(
                borderRadius : BorderRadius.circular(10),
                child: Image.network(
                imgURLs[index],
                fit: BoxFit.cover,
          ),
          );
        }
      ),
    );
  }
}
