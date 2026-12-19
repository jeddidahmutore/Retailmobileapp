import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../controllers/cart_controller.dart';
import 'account_screen.dart';
import 'cart_screen.dart';
import 'home_screen.dart';
import 'orders_screen.dart';

/// Bottom navigation shell. Each tab has its own route so it can be linked to directly.
class Shell extends StatelessWidget {
  const Shell({super.key, required this.index});
  final int index;

  static const routes = ['/', '/cart', '/orders', '/account'];

  @override
  Widget build(BuildContext context) {
    final cart = Get.find<CartController>();
    const pages = [HomeScreen(), CartScreen(), OrdersScreen(), AccountScreen()];
    return Scaffold(
      body: SafeArea(child: pages[index]),
      bottomNavigationBar: Obx(() => NavigationBar(
            selectedIndex: index,
            backgroundColor: Colors.white,
            onDestinationSelected: (i) {
              if (i != index) Get.offAllNamed(routes[i]);
            },
            destinations: [
              const NavigationDestination(icon: Icon(Icons.storefront_outlined), selectedIcon: Icon(Icons.storefront), label: 'Shop'),
              NavigationDestination(
                icon: Badge(
                  isLabelVisible: cart.count > 0,
                  label: Text('${cart.count}'),
                  child: const Icon(Icons.shopping_cart_outlined),
                ),
                selectedIcon: const Icon(Icons.shopping_cart),
                label: 'Cart',
              ),
              const NavigationDestination(icon: Icon(Icons.receipt_long_outlined), selectedIcon: Icon(Icons.receipt_long), label: 'Orders'),
              const NavigationDestination(icon: Icon(Icons.person_outline), selectedIcon: Icon(Icons.person), label: 'Account'),
            ],
          )),
    );
  }
}
