import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class AuthProvider extends ChangeNotifier {
  bool isLoggedIn = false;

  void login() {
    isLoggedIn = true;
    notifyListeners();
  }

  void logout() {
    isLoggedIn = false;
    notifyListeners();
  }
}

class Task40dashboard extends StatelessWidget {
  const Task40dashboard({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => AuthProvider(),
      child: const MaterialApp(
        home: AuthScreen(),
      ),
    );
  }
}

class AuthScreen extends StatelessWidget {
  const AuthScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<AuthProvider>(
      builder: (context, provider, child) {
        return Scaffold(
          appBar: AppBar(
            title: const Text("Authentication"),
          ),
          body: Center(
            child: provider.isLoggedIn
                ? Column(
              mainAxisAlignment:
              MainAxisAlignment.center,
              children: [
                const Text(
                  "Welcome User",
                  style: TextStyle(
                    fontSize: 25,
                  ),
                ),
                ElevatedButton(
                  onPressed: () {
                    provider.logout();
                  },
                  child: const Text(
                    "Logout",
                  ),
                ),
              ],
            )
                : ElevatedButton(
              onPressed: () {
                provider.login();
              },
              child: const Text(
                "Login",
              ),
            ),
          ),
        );
      },
    );
  }
}