import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../models/product.dart';
import '../theme.dart';
import 'product_art.dart';

class ProductCard extends StatelessWidget {
  const ProductCard({super.key, required this.product});
  final Product product;

  @override
  Widget build(BuildContext context) {
    return Card(
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: () => Get.toNamed('/product/${product.id}'),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Expanded(
            child: Stack(children: [
              Positioned.fill(child: ProductArt(product: product, radius: 0)),
              if (product.onSale)
                Positioned(
                  left: 8,
                  top: 8,
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                    decoration: BoxDecoration(color: const Color(0xFFD92D20), borderRadius: BorderRadius.circular(8)),
                    child: Text('-${product.discountPercent}%',
                        style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w700, fontSize: 12)),
                  ),
                ),
            ]),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(10, 8, 10, 10),
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text(product.name, maxLines: 1, overflow: TextOverflow.ellipsis, style: const TextStyle(fontWeight: FontWeight.w600)),
              const SizedBox(height: 2),
              Row(children: [
                const Icon(Icons.star_rounded, size: 15, color: Brand.gold),
                Flexible(
                  child: Text(' ${product.rating}  (${product.reviews})',
                      maxLines: 1, overflow: TextOverflow.ellipsis, style: TextStyle(fontSize: 12, color: Colors.grey.shade600)),
                ),
              ]),
              const SizedBox(height: 4),
              Wrap(spacing: 6, crossAxisAlignment: WrapCrossAlignment.center, children: [
                Text(money.format(product.price), style: const TextStyle(fontWeight: FontWeight.w800, color: Brand.green)),
                if (product.onSale)
                  Text(money.format(product.oldPrice),
                      style: TextStyle(fontSize: 12, color: Colors.grey.shade500, decoration: TextDecoration.lineThrough)),
              ]),
            ]),
          ),
        ]),
      ),
    );
  }
}
