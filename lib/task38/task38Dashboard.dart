import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class CartProvider extends ChangeNotifier {
  int totalPrice = 0;

  void addItem(int price) {
    totalPrice += price;
    notifyListeners();
  }

  void removeItem(int price) {
    totalPrice -= price;
    notifyListeners();
  }
}

class Task38dashboard extends StatelessWidget {
  const Task38dashboard({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => CartProvider(),
      child: const MaterialApp(
        home: CartScreen(),
      ),
    );
  }
}

class CartScreen extends StatelessWidget {
  const CartScreen({super.key});

  @override
  Widget build(BuildContext context) {
    List<int> prices = [100, 200, 300];

    return Scaffold(
      appBar: AppBar(
        title: const Text("Shopping Cart"),
      ),
      body: Column(
        children: [
          Expanded(
            child: ListView.builder(
              itemCount: prices.length,
              itemBuilder: (context, index) {
                return ListTile(
                  title: Text(
                    "Product ${index + 1}",
                  ),
                  subtitle: Text(
                    "₹${prices[index]}",
                  ),
                  trailing: ElevatedButton(
                    onPressed: () {
                      context
                          .read<CartProvider>()
                          .addItem(prices[index]);
                    },
                    child: const Text("Add"),
                  ),
                );
              },
            ),
          ),
          Consumer<CartProvider>(
            builder: (context, provider, child) {
              return Padding(
                padding: const EdgeInsets.all(20),
                child: Text(
                  "Total : ₹${provider.totalPrice}",
                  style: const TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}