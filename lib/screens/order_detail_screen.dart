import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../controllers/order_controller.dart';
import '../models/product.dart';
import '../theme.dart';
import '../widgets/summary_row.dart';
import 'orders_screen.dart';

class OrderDetailScreen extends StatelessWidget {
  const OrderDetailScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<OrderController>();
    final id = Get.parameters['id'];
    final justPlaced = Get.parameters['placed'] == '1';
    return Obx(() {
      final order = controller.orders.firstWhereOrNull((o) => o.id == id);
      return Scaffold(
        appBar: AppBar(
          title: Text(order?.id ?? 'Order'),
          leading: IconButton(icon: const Icon(Icons.arrow_back), onPressed: () => Get.offAllNamed('/orders')),
        ),
        body: order == null
            ? const Center(child: Text('Order not found'))
            : ListView(padding: const EdgeInsets.all(16), children: [
                if (justPlaced)
                  Container(
                    padding: const EdgeInsets.all(18),
                    margin: const EdgeInsets.only(bottom: 16),
                    decoration: BoxDecoration(color: Brand.green, borderRadius: BorderRadius.circular(18)),
                    child: Row(children: [
                      const Icon(Icons.check_circle, color: Colors.white, size: 44),
                      const SizedBox(width: 14),
                      Expanded(
                        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                          const Text('Order placed', style: TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.w800)),
                          Text(
                            order.payment == 'EcoCash'
                                ? 'Approve the EcoCash prompt on ${order.phone} to pay ${money.format(order.total)}.'
                                : 'We will send updates to ${order.phone}.',
                            style: const TextStyle(color: Colors.white70),
                          ),
                        ]),
                      ),
                    ]),
                  ),
                const Text('Tracking', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w800)),
                const SizedBox(height: 8),
                Card(
                  child: Padding(
                    padding: const EdgeInsets.all(14),
                    child: Column(children: [
                      for (final s in OrderStatus.values) _TrackStep(status: s, reached: order.status.index >= s.index, last: s == OrderStatus.delivered),
                    ]),
                  ),
                ),
                const SizedBox(height: 16),
                const Text('Items', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w800)),
                const SizedBox(height: 8),
                Card(
                  child: Padding(
                    padding: const EdgeInsets.all(14),
                    child: Column(children: [
                      for (final i in order.items)
                        SummaryRow('${i.quantity} x ${i.product.name}${i.size != null ? ' (size ${i.size})' : ''}', money.format(i.total)),
                      const Divider(),
                      SummaryRow('Delivery', order.delivery == 0 ? 'Free' : money.format(order.delivery)),
                      SummaryRow('Total', money.format(order.total), bold: true),
                    ]),
                  ),
                ),
                const SizedBox(height: 16),
                const Text('Delivery', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w800)),
                const SizedBox(height: 8),
                Card(
                  child: ListTile(
                    leading: const Icon(Icons.location_on_outlined, color: Brand.green),
                    title: Text(order.customer),
                    subtitle: Text('${order.address}, ${order.city}\n${order.phone}  ·  ${order.payment}'),
                    isThreeLine: true,
                  ),
                ),
                const SizedBox(height: 16),
                if (order.status != OrderStatus.delivered)
                  OutlinedButton.icon(
                    key: const Key('advance'),
                    icon: const Icon(Icons.fast_forward_outlined),
                    label: const Text('Simulate next delivery step'),
                    onPressed: () => controller.advance(order),
                  ),
              ]),
      );
    });
  }
}

class _TrackStep extends StatelessWidget {
  const _TrackStep({required this.status, required this.reached, required this.last});
  final OrderStatus status;
  final bool reached;
  final bool last;

  @override
  Widget build(BuildContext context) {
    final color = reached ? statusColor(status) : Colors.black26;
    return IntrinsicHeight(
      child: Row(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
        Column(children: [
          Icon(reached ? Icons.check_circle : Icons.radio_button_unchecked, color: color),
          if (!last) Expanded(child: Container(width: 2, color: color.withValues(alpha: 0.4))),
        ]),
        const SizedBox(width: 12),
        Padding(
          padding: const EdgeInsets.only(top: 2, bottom: 18),
          child: Text(status.label, style: TextStyle(fontWeight: reached ? FontWeight.w700 : FontWeight.w400, color: reached ? Brand.dark : Colors.black45)),
        ),
      ]),
    );
  }
}
