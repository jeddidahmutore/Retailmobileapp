import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'controllers/cart_controller.dart';
import 'controllers/order_controller.dart';
import 'controllers/shop_controller.dart';
import 'data/product_repository.dart';
import 'demo_seed.dart';
import 'screens/checkout_screen.dart';
import 'screens/order_detail_screen.dart';
import 'screens/product_screen.dart';
import 'screens/shell.dart';
import 'theme.dart';

/// Build with --dart-define=USE_FIREBASE=true after running `flutterfire configure`
/// to load products from Cloud Firestore instead of the bundled catalogue.
const useFirebase = bool.fromEnvironment('USE_FIREBASE');

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  ProductRepository repository = DemoProductRepository();
  if (useFirebase) {
    try {
      await Firebase.initializeApp();
      repository = FirestoreProductRepository(FirebaseFirestore.instance);
    } catch (e) {
      debugPrint('Firebase unavailable, using demo catalogue: $e');
    }
  }
  runApp(MusikaApp(repository: repository, seed: Uri.base.toString().contains('demo=1')));
}

class MusikaApp extends StatelessWidget {
  const MusikaApp({super.key, required this.repository, this.seed = false});

  final ProductRepository repository;
  final bool seed;

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      title: 'Musika',
      debugShowCheckedModeBanner: false,
      theme: buildTheme(),
      initialRoute: '/',
      initialBinding: BindingsBuilder(() {
        Get.put(ShopController(repository), permanent: true);
        final cart = Get.put(CartController(), permanent: true);
        final orders = Get.put(OrderController(), permanent: true);
        if (seed) seedDemo(cart, orders);
      }),
      getPages: [
        GetPage(name: '/', page: () => const Shell(index: 0)),
        GetPage(name: '/cart', page: () => const Shell(index: 1)),
        GetPage(name: '/orders', page: () => const Shell(index: 2)),
        GetPage(name: '/account', page: () => const Shell(index: 3)),
        GetPage(name: '/product/:id', page: () => const ProductScreen()),
        GetPage(name: '/checkout', page: () => const CheckoutScreen()),
        GetPage(name: '/order/:id', page: () => const OrderDetailScreen()),
      ],
      unknownRoute: GetPage(name: '/404', page: () => const Shell(index: 0)),
    );
  }
}
