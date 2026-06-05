import 'dart:async';
import 'package:flutter/material.dart';

class Task16dashboard extends StatefulWidget {
  const Task16dashboard({super.key});

  @override
  State<Task16dashboard> createState() => _Task16dashboardState();
}

class _Task16dashboardState extends State<Task16dashboard> {
  final PageController _pageController = PageController();

  final List<String> images = [
    "https://picsum.photos/id/101/600/300",
    "https://picsum.photos/id/102/600/300",
    "https://picsum.photos/id/103/600/300",
    "https://picsum.photos/id/104/600/300",
  ];

  int currentPage = 0;
  Timer? timer;

  @override
  void initState() {
    super.initState();

    timer = Timer.periodic(const Duration(seconds: 3), (timer) {
      if (currentPage < images.length - 1) {
        currentPage++;
      } else {
        currentPage = 0;
      }

      _pageController.animateToPage(
        currentPage,
        duration: const Duration(milliseconds: 500),
        curve: Curves.easeInOut,
      );
    });
  }

  @override
  void dispose() {
    timer?.cancel();
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Image Carousel"),
      ),
      body: PageView.builder(
        controller: _pageController,
        itemCount: images.length,
        itemBuilder: (context, index) {
          return Image.network(
            images[index],
            fit: BoxFit.cover,
          );
        },
      ),
    );
  }
}