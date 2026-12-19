import 'package:flutter/material.dart';

class Product {
  const Product({
    required this.id,
    required this.name,
    required this.category,
    required this.price,
    required this.description,
    required this.icon,
    required this.color,
    this.rating = 4.5,
    this.reviews = 0,
    this.sizes = const [],
    this.stock = 10,
    this.oldPrice,
  });

  final String id;
  final String name;
  final String category;
  final double price;
  final double? oldPrice;
  final String description;
  final IconData icon;
  final Color color;
  final double rating;
  final int reviews;
  final List<String> sizes;
  final int stock;

  bool get onSale => oldPrice != null && oldPrice! > price;
  int get discountPercent => onSale ? (((oldPrice! - price) / oldPrice!) * 100).round() : 0;

  /// Builds a product from a Firestore document. Icon and colour come from the category.
  factory Product.fromMap(String id, Map<String, dynamic> m) {
    final style = categoryStyle(m['category'] as String? ?? 'Home');
    return Product(
      id: id,
      name: m['name'] as String? ?? 'Product',
      category: m['category'] as String? ?? 'Home',
      price: (m['price'] as num? ?? 0).toDouble(),
      oldPrice: (m['oldPrice'] as num?)?.toDouble(),
      description: m['description'] as String? ?? '',
      icon: style.$1,
      color: style.$2,
      rating: (m['rating'] as num? ?? 4.5).toDouble(),
      reviews: m['reviews'] as int? ?? 0,
      sizes: List<String>.from(m['sizes'] as List? ?? const []),
      stock: m['stock'] as int? ?? 0,
    );
  }
}

(IconData, Color) categoryStyle(String category) => switch (category) {
      'Footwear' => (Icons.directions_run_rounded, const Color(0xFFFF7A45)),
      'Clothing' => (Icons.checkroom_rounded, const Color(0xFF7A5AF8)),
      'Groceries' => (Icons.shopping_basket_rounded, const Color(0xFF12B76A)),
      'Electronics' => (Icons.headphones_rounded, const Color(0xFF2E90FA)),
      _ => (Icons.chair_rounded, const Color(0xFFEAAA08)),
    };

class CartItem {
  CartItem({required this.product, this.size, this.quantity = 1});

  final Product product;
  final String? size;
  int quantity;

  String get key => '${product.id}|${size ?? ''}';
  double get total => product.price * quantity;
}

enum OrderStatus { placed, packed, outForDelivery, delivered }

extension OrderStatusLabel on OrderStatus {
  String get label => switch (this) {
        OrderStatus.placed => 'Order placed',
        OrderStatus.packed => 'Packed',
        OrderStatus.outForDelivery => 'Out for delivery',
        OrderStatus.delivered => 'Delivered',
      };
}

class Order {
  Order({
    required this.id,
    required this.items,
    required this.subtotal,
    required this.delivery,
    required this.customer,
    required this.phone,
    required this.address,
    required this.city,
    required this.payment,
    required this.placedAt,
    this.status = OrderStatus.placed,
  });

  final String id;
  final List<CartItem> items;
  final double subtotal;
  final double delivery;
  final String customer;
  final String phone;
  final String address;
  final String city;
  final String payment;
  final DateTime placedAt;
  OrderStatus status;

  double get total => subtotal + delivery;
  int get itemCount => items.fold(0, (n, i) => n + i.quantity);
}
