import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../controllers/cart_controller.dart';
import '../theme.dart';
import '../widgets/product_art.dart';
import '../widgets/summary_row.dart';

class CartScreen extends StatelessWidget {
  const CartScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final cart = Get.find<CartController>();
    return Obx(() {
      if (cart.items.isEmpty) {
        return Center(
          child: Padding(
            padding: const EdgeInsets.all(32),
            child: Column(mainAxisSize: MainAxisSize.min, children: [
              Icon(Icons.shopping_cart_outlined, size: 72, color: Colors.grey.shade400),
              const SizedBox(height: 12),
              const Text('Your cart is empty', style: TextStyle(fontSize: 20, fontWeight: FontWeight.w700)),
              const SizedBox(height: 6),
              const Text('Browse the shop and add something you like.', style: TextStyle(color: Colors.black54)),
              const SizedBox(height: 18),
              OutlinedButton(onPressed: () => Get.offAllNamed('/'), child: const Text('Start shopping')),
            ]),
          ),
        );
      }
      return Column(children: [
        Expanded(
          child: ListView(padding: const EdgeInsets.all(16), children: [
            Text('Cart (${cart.count} items)', style: const TextStyle(fontSize: 24, fontWeight: FontWeight.w800, color: Brand.dark)),
            const SizedBox(height: 12),
            if (cart.toFreeDelivery > 0)
              Container(
                padding: const EdgeInsets.all(12),
                margin: const EdgeInsets.only(bottom: 12),
                decoration: BoxDecoration(color: const Color(0xFFFFF8E1), borderRadius: BorderRadius.circular(12)),
                child: Row(children: [
                  const Icon(Icons.local_shipping_outlined, color: Color(0xFFB54708)),
                  const SizedBox(width: 10),
                  Expanded(child: Text('Add ${money.format(cart.toFreeDelivery)} more for free delivery')),
                ]),
              ),
            for (final item in cart.items)
              Padding(
                padding: const EdgeInsets.only(bottom: 10),
                child: Card(
                  child: Padding(
                    padding: const EdgeInsets.all(10),
                    child: Row(children: [
                      SizedBox(width: 72, height: 72, child: ProductArt(product: item.product, size: 34)),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                          Text(item.product.name, style: const TextStyle(fontWeight: FontWeight.w700)),
                          if (item.size != null) Text('Size ${item.size}', style: const TextStyle(color: Colors.black54)),
                          const SizedBox(height: 4),
                          Text(money.format(item.total), style: const TextStyle(fontWeight: FontWeight.w800, color: Brand.green)),
                        ]),
                      ),
                      Column(children: [
                        IconButton(
                          tooltip: 'Remove',
                          icon: const Icon(Icons.delete_outline),
                          onPressed: () => cart.remove(item),
                        ),
                        Row(mainAxisSize: MainAxisSize.min, children: [
                          _Step(icon: Icons.remove, onTap: () => cart.setQuantity(item, item.quantity - 1)),
                          SizedBox(width: 28, child: Text('${item.quantity}', textAlign: TextAlign.center)),
                          _Step(icon: Icons.add, onTap: () => cart.setQuantity(item, item.quantity + 1)),
                        ]),
                      ]),
                    ]),
                  ),
                ),
              ),
          ]),
        ),
        Container(
          color: Colors.white,
          padding: const EdgeInsets.fromLTRB(16, 12, 16, 12),
          child: Column(children: [
            SummaryRow('Subtotal', money.format(cart.subtotal)),
            SummaryRow('Delivery', cart.delivery == 0 ? 'Free' : money.format(cart.delivery)),
            const Divider(),
            SummaryRow('Total', money.format(cart.total), bold: true),
            const SizedBox(height: 10),
            FilledButton(
              key: const Key('checkout'),
              onPressed: () => Get.toNamed('/checkout'),
              child: const Text('Checkout'),
            ),
          ]),
        ),
      ]);
    });
  }
}

class _Step extends StatelessWidget {
  const _Step({required this.icon, required this.onTap});
  final IconData icon;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) => InkWell(
        borderRadius: BorderRadius.circular(8),
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.all(4),
          decoration: BoxDecoration(border: Border.all(color: const Color(0xFFD0D5DD)), borderRadius: BorderRadius.circular(8)),
          child: Icon(icon, size: 16),
        ),
      );
}
