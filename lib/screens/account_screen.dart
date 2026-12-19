import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../controllers/order_controller.dart';
import '../controllers/shop_controller.dart';
import '../theme.dart';

class AccountScreen extends StatelessWidget {
  const AccountScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final shop = Get.find<ShopController>();
    final orders = Get.find<OrderController>();
    return ListView(padding: const EdgeInsets.all(16), children: [
      const Text('Account', style: TextStyle(fontSize: 24, fontWeight: FontWeight.w800, color: Brand.dark)),
      const SizedBox(height: 12),
      Card(
        child: ListTile(
          contentPadding: const EdgeInsets.all(14),
          leading: const CircleAvatar(radius: 26, backgroundColor: Brand.green, child: Text('TM', style: TextStyle(color: Colors.white, fontWeight: FontWeight.w700))),
          title: const Text('Tendai Moyo', style: TextStyle(fontWeight: FontWeight.w800)),
          subtitle: Obx(() => Text('Mutare  ·  ${orders.orders.length} orders')),
        ),
      ),
      const SizedBox(height: 16),
      Card(
        child: Column(children: [
          const ListTile(leading: Icon(Icons.location_on_outlined), title: Text('Saved addresses'), trailing: Icon(Icons.chevron_right)),
          const Divider(height: 1),
          const ListTile(leading: Icon(Icons.phone_android), title: Text('EcoCash wallet'), subtitle: Text('077 *** 4567'), trailing: Icon(Icons.chevron_right)),
          const Divider(height: 1),
          const ListTile(leading: Icon(Icons.notifications_outlined), title: Text('Notifications'), trailing: Icon(Icons.chevron_right)),
          const Divider(height: 1),
          ListTile(
            leading: const Icon(Icons.cloud_outlined),
            title: const Text('Product data source'),
            subtitle: Text(shop.repository.sourceName),
          ),
        ]),
      ),
      const SizedBox(height: 16),
      const Card(
        child: ListTile(
          leading: Icon(Icons.support_agent),
          title: Text('Help and support'),
          subtitle: Text('Chat with us on WhatsApp, 8am to 6pm'),
        ),
      ),
    ]);
  }
}
