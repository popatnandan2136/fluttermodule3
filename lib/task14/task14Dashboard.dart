import 'package:flutter/material.dart';

class Task14dashboard extends StatelessWidget {
  Task14dashboard({super.key});

  final List<String> imageUrls = [
    "https://picsum.photos/id/101/300/300",
    "https://picsum.photos/id/102/300/300",
    "https://picsum.photos/id/103/300/300",
    "https://picsum.photos/id/104/300/300",
    "https://picsum.photos/id/112/300/300",
    "https://picsum.photos/id/106/300/300",
    "https://picsum.photos/id/107/300/300",
    "https://picsum.photos/id/108/300/300",
    "https://picsum.photos/id/109/300/300",
    "https://picsum.photos/id/110/300/300",
    "https://picsum.photos/id/111/300/300",
    "https://picsum.photos/id/112/300/300",
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Photo Gallery"),
      ),
      body: GridView.builder(
        padding: const EdgeInsets.all(10),
        itemCount: imageUrls.length,
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 3,
          crossAxisSpacing: 10,
          mainAxisSpacing: 10,
        ),
        itemBuilder: (context, index) {
          return ClipRRect(
            borderRadius: BorderRadius.circular(10),
            child: Image.network(
              imageUrls[index],
              fit: BoxFit.cover,
              loadingBuilder: (
                  BuildContext context,
                  Widget child,
                  ImageChunkEvent? loadingProgress,
                  ) {
                if (loadingProgress == null) {
                  return child;
                }

                return const Center(
                  child: CircularProgressIndicator(),
                );
              },
            ),
          );
        },
      ),
    );
  }
}