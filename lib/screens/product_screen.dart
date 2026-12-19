import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../controllers/cart_controller.dart';
import '../controllers/shop_controller.dart';
import '../models/product.dart';
import '../theme.dart';
import '../widgets/product_art.dart';

class ProductScreen extends StatefulWidget {
  const ProductScreen({super.key});

  @override
  State<ProductScreen> createState() => _ProductScreenState();
}

class _ProductScreenState extends State<ProductScreen> {
  String? size;
  int quantity = 1;

  @override
  Widget build(BuildContext context) {
    final shop = Get.find<ShopController>();
    final cart = Get.find<CartController>();
    return Obx(() {
      final Product? product = shop.byId(Get.parameters['id'] ?? '');
      if (product == null) {
        return Scaffold(
          appBar: AppBar(),
          body: Center(child: shop.loading.value ? const CircularProgressIndicator() : const Text('Product not found')),
        );
      }
      size ??= product.sizes.isNotEmpty ? product.sizes[product.sizes.length ~/ 2] : null;
      return Scaffold(
        appBar: AppBar(
          leading: IconButton(icon: const Icon(Icons.arrow_back), onPressed: () => Get.previousRoute.isEmpty ? Get.offAllNamed('/') : Get.back()),
          title: Text(product.category),
          actions: [
            IconButton(icon: const Icon(Icons.shopping_cart_outlined), onPressed: () => Get.offAllNamed('/cart')),
          ],
        ),
        body: ListView(padding: const EdgeInsets.all(16), children: [
          SizedBox(height: 250, child: ProductArt(product: product, size: 120, radius: 22)),
          const SizedBox(height: 18),
          Text(product.name, style: const TextStyle(fontSize: 24, fontWeight: FontWeight.w800, color: Brand.dark)),
          const SizedBox(height: 6),
          Row(children: [
            const Icon(Icons.star_rounded, color: Brand.gold, size: 20),
            Text(' ${product.rating}', style: const TextStyle(fontWeight: FontWeight.w700)),
            Text('  ${product.reviews} reviews', style: const TextStyle(color: Colors.black54)),
            const Spacer(),
            Text(product.stock <= 5 ? 'Only ${product.stock} left' : 'In stock',
                style: TextStyle(color: product.stock <= 5 ? const Color(0xFFD92D20) : Brand.green, fontWeight: FontWeight.w600)),
          ]),
          const SizedBox(height: 12),
          Row(crossAxisAlignment: CrossAxisAlignment.end, children: [
            Text(money.format(product.price), style: const TextStyle(fontSize: 28, fontWeight: FontWeight.w800, color: Brand.green)),
            if (product.onSale) ...[
              const SizedBox(width: 10),
              Text(money.format(product.oldPrice),
                  style: const TextStyle(fontSize: 16, color: Colors.black45, decoration: TextDecoration.lineThrough)),
              const SizedBox(width: 8),
              Text('Save ${product.discountPercent}%', style: const TextStyle(color: Color(0xFFD92D20), fontWeight: FontWeight.w700)),
            ],
          ]),
          const SizedBox(height: 14),
          Text(product.description, style: const TextStyle(fontSize: 15, height: 1.45, color: Colors.black87)),
          if (product.sizes.isNotEmpty) ...[
            const SizedBox(height: 18),
            const Text('Size', style: TextStyle(fontWeight: FontWeight.w700)),
            const SizedBox(height: 8),
            Wrap(spacing: 8, runSpacing: 8, children: [
              for (final s in product.sizes)
                ChoiceChip(
                  label: Text(s),
                  selected: size == s,
                  showCheckmark: false,
                  selectedColor: Brand.green,
                  labelStyle: TextStyle(color: size == s ? Colors.white : Brand.dark, fontWeight: FontWeight.w600),
                  onSelected: (_) => setState(() => size = s),
                ),
            ]),
          ],
          const SizedBox(height: 18),
          Row(children: [
            const Text('Quantity', style: TextStyle(fontWeight: FontWeight.w700)),
            const Spacer(),
            IconButton.outlined(onPressed: quantity > 1 ? () => setState(() => quantity--) : null, icon: const Icon(Icons.remove)),
            SizedBox(width: 40, child: Text('$quantity', textAlign: TextAlign.center, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w700))),
            IconButton.outlined(onPressed: quantity < product.stock ? () => setState(() => quantity++) : null, icon: const Icon(Icons.add)),
          ]),
        ]),
        bottomNavigationBar: SafeArea(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 12),
            child: FilledButton.icon(
              key: const Key('add-to-cart'),
              icon: const Icon(Icons.add_shopping_cart),
              label: Text('Add to cart  ·  ${money.format(product.price * quantity)}'),
              onPressed: () {
                final ok = cart.add(product, size: size, quantity: quantity);
                ScaffoldMessenger.of(context).showSnackBar(SnackBar(
                  content: Text(ok ? '${product.name} added to cart' : 'Not enough stock for that quantity'),
                  action: ok ? SnackBarAction(label: 'View cart', onPressed: () => Get.offAllNamed('/cart')) : null,
                ));
              },
            ),
          ),
        ),
      );
    });
  }
}
