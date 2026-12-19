import 'package:flutter/material.dart';

import '../models/product.dart';

/// Product image placeholder: a tinted tile with the category icon.
class ProductArt extends StatelessWidget {
  const ProductArt({super.key, required this.product, this.size = 56, this.radius = 14});

  final Product product;
  final double size;
  final double radius;

  @override
  Widget build(BuildContext context) => Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [product.color.withValues(alpha: 0.18), product.color.withValues(alpha: 0.05)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          borderRadius: BorderRadius.circular(radius),
        ),
        alignment: Alignment.center,
        child: Icon(product.icon, size: size, color: product.color),
      );
}
