import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class ThemeProvider extends ChangeNotifier {
  bool isDark = false;

  void changeTheme() {
    isDark = !isDark;
    notifyListeners();
  }
}

class Task39dashboard extends StatelessWidget {
  const Task39dashboard({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => ThemeProvider(),
      child: Consumer<ThemeProvider>(
        builder: (context, provider, child) {
          return MaterialApp(
            theme: provider.isDark
                ? ThemeData.dark()
                : ThemeData.light(),
            home: const ThemeScreen(),
          );
        },
      ),
    );
  }
}

class ThemeScreen extends StatelessWidget {
  const ThemeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Theme Switcher"),
      ),
      body: Center(
        child: Switch(
          value: context.watch<ThemeProvider>().isDark,
          onChanged: (value) {
            context
                .read<ThemeProvider>()
                .changeTheme();
          },
        ),
      ),
    );
  }
}