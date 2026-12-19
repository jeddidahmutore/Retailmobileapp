import 'dart:math';

import 'package:get/get.dart';

import '../models/product.dart';
import 'cart_controller.dart';

class OrderController extends GetxController {
  final orders = <Order>[].obs;
  final _rand = Random();

  Order place({
    required CartController cart,
    required String customer,
    required String phone,
    required String address,
    required String city,
    required String payment,
    String? id,
    DateTime? placedAt,
    bool clearCart = true,
  }) {
    final order = Order(
      id: id ?? 'MSK${100000 + _rand.nextInt(899999)}',
      items: cart.items.map((i) => CartItem(product: i.product, size: i.size, quantity: i.quantity)).toList(),
      subtotal: cart.subtotal,
      delivery: cart.delivery,
      customer: customer,
      phone: phone,
      address: address,
      city: city,
      payment: payment,
      placedAt: placedAt ?? DateTime.now(),
    );
    orders.insert(0, order);
    if (clearCart) cart.clear();
    return order;
  }

  /// Moves an order one step along, as a shop assistant would in the back office.
  void advance(Order order) {
    if (order.status.index < OrderStatus.values.length - 1) {
      order.status = OrderStatus.values[order.status.index + 1];
      orders.refresh();
    }
  }
}
