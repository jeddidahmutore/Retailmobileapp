import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';

import '../controllers/order_controller.dart';
import '../models/product.dart';
import '../theme.dart';

final _date = DateFormat('d MMM yyyy, HH:mm');

Color statusColor(OrderStatus s) => switch (s) {
      OrderStatus.placed => const Color(0xFF2E90FA),
      OrderStatus.packed => const Color(0xFFF79009),
      OrderStatus.outForDelivery => const Color(0xFF7A5AF8),
      OrderStatus.delivered => Brand.green,
    };

class OrdersScreen extends StatelessWidget {
  const OrdersScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final orders = Get.find<OrderController>();
    return Obx(() {
      if (orders.orders.isEmpty) {
        return const Center(
          child: Column(mainAxisSize: MainAxisSize.min, children: [
            Icon(Icons.receipt_long_outlined, size: 72, color: Colors.black26),
            SizedBox(height: 12),
            Text('No orders yet', style: TextStyle(fontSize: 20, fontWeight: FontWeight.w700)),
            SizedBox(height: 6),
            Text('Orders you place will show here.', style: TextStyle(color: Colors.black54)),
          ]),
        );
      }
      return ListView(padding: const EdgeInsets.all(16), children: [
        const Text('My orders', style: TextStyle(fontSize: 24, fontWeight: FontWeight.w800, color: Brand.dark)),
        const SizedBox(height: 12),
        for (final o in orders.orders)
          Padding(
            padding: const EdgeInsets.only(bottom: 10),
            child: Card(
              child: ListTile(
                contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
                onTap: () => Get.toNamed('/order/${o.id}'),
                title: Text(o.id, style: const TextStyle(fontWeight: FontWeight.w800)),
                subtitle: Text('${o.itemCount} items  ·  ${_date.format(o.placedAt)}'),
                trailing: Column(mainAxisAlignment: MainAxisAlignment.center, crossAxisAlignment: CrossAxisAlignment.end, children: [
                  Text(money.format(o.total), style: const TextStyle(fontWeight: FontWeight.w800)),
                  const SizedBox(height: 4),
                  StatusPill(o.status),
                ]),
              ),
            ),
          ),
      ]);
    });
  }
}

class StatusPill extends StatelessWidget {
  const StatusPill(this.status, {super.key});
  final OrderStatus status;

  @override
  Widget build(BuildContext context) => Container(
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
        decoration: BoxDecoration(color: statusColor(status).withValues(alpha: 0.12), borderRadius: BorderRadius.circular(20)),
        child: Text(status.label, style: TextStyle(color: statusColor(status), fontSize: 12, fontWeight: FontWeight.w700)),
      );
}
