import 'package:flutter/material.dart';

class Task26dashboard extends StatefulWidget {
  const Task26dashboard({super.key});

  @override
  State<Task26dashboard> createState() =>
      _Task26dashboardState();
}

class _Task26dashboardState
    extends State<Task26dashboard> {
  final ScrollController scrollController =
  ScrollController();

  List<int> items =
  List.generate(20, (index) => index + 1);

  @override
  void initState() {
    super.initState();

    scrollController.addListener(() {
      if (scrollController.position.pixels ==
          scrollController.position.maxScrollExtent) {
        loadMoreData();
      }
    });
  }

  void loadMoreData() {
    setState(() {
      items.addAll(
        List.generate(
          10,
              (index) => items.length + index + 1,
        ),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Infinite Scroll"),
      ),
      body: ListView.builder(
        controller: scrollController,
        itemCount: items.length,
        itemBuilder: (context, index) {
          return ListTile(
            title: Text(
              "Item ${items[index]}",
            ),
          );
        },
      ),
    );
  }
}