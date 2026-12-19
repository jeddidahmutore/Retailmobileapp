import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../controllers/shop_controller.dart';
import '../data/catalogue.dart';
import '../theme.dart';
import '../widgets/product_card.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final shop = Get.find<ShopController>();
    return Obx(() {
      if (shop.loading.value) return const Center(child: CircularProgressIndicator());
      if (shop.error.value != null) {
        return Center(
          child: Column(mainAxisSize: MainAxisSize.min, children: [
            Text(shop.error.value!, textAlign: TextAlign.center),
            const SizedBox(height: 12),
            OutlinedButton(onPressed: shop.load, child: const Text('Try again')),
          ]),
        );
      }
      final items = shop.visible;
      return CustomScrollView(slivers: [
        SliverPadding(
          padding: const EdgeInsets.fromLTRB(16, 12, 16, 0),
          sliver: SliverList.list(children: [
            Row(children: [
              const Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text('Mhoro, Tendai', style: TextStyle(color: Colors.black54)),
                Text('Musika', style: TextStyle(fontSize: 26, fontWeight: FontWeight.w800, color: Brand.dark)),
              ]),
              const Spacer(),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(20)),
                child: const Row(children: [
                  Icon(Icons.location_on_outlined, size: 16, color: Brand.green),
                  SizedBox(width: 4),
                  Text('Mutare', style: TextStyle(fontWeight: FontWeight.w600)),
                ]),
              ),
            ]),
            const SizedBox(height: 14),
            TextField(
              key: const Key('search'),
              onChanged: (v) => shop.query.value = v,
              decoration: const InputDecoration(
                hintText: 'Search shoes, groceries, electronics',
                prefixIcon: Icon(Icons.search),
                contentPadding: EdgeInsets.symmetric(vertical: 0),
              ),
            ),
            const SizedBox(height: 14),
            if (shop.query.value.isEmpty && shop.category.value == 'All') const _PromoBanner(),
            const SizedBox(height: 14),
            SizedBox(
              height: 38,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                itemCount: categories.length,
                separatorBuilder: (_, __) => const SizedBox(width: 8),
                itemBuilder: (_, i) {
                  final c = categories[i];
                  return ChoiceChip(
                    label: Text(c),
                    selected: shop.category.value == c,
                    onSelected: (_) => shop.category.value = c,
                    selectedColor: Brand.green,
                    labelStyle: TextStyle(color: shop.category.value == c ? Colors.white : Brand.dark, fontWeight: FontWeight.w600),
                    showCheckmark: false,
                  );
                },
              ),
            ),
            const SizedBox(height: 14),
            Text('${items.length} products', style: const TextStyle(color: Colors.black54)),
            const SizedBox(height: 8),
          ]),
        ),
        if (items.isEmpty)
          const SliverFillRemaining(hasScrollBody: false, child: Center(child: Text('No products match your search.')))
        else
          SliverPadding(
            padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
            sliver: SliverGrid.builder(
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                mainAxisSpacing: 12,
                crossAxisSpacing: 12,
                childAspectRatio: 0.74,
              ),
              itemCount: items.length,
              itemBuilder: (_, i) => ProductCard(product: items[i]),
            ),
          ),
      ]);
    });
  }
}

class _PromoBanner extends StatelessWidget {
  const _PromoBanner();

  @override
  Widget build(BuildContext context) => Container(
        padding: const EdgeInsets.all(18),
        decoration: BoxDecoration(
          gradient: const LinearGradient(colors: [Brand.green, Color(0xFF0A5C37)]),
          borderRadius: BorderRadius.circular(18),
        ),
        child: const Row(children: [
          Expanded(
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text('Festive deals', style: TextStyle(color: Brand.gold, fontWeight: FontWeight.w700)),
              SizedBox(height: 4),
              Text('Free delivery on orders over US\$50', style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.w800)),
              SizedBox(height: 4),
              Text('Pay with EcoCash, card or cash on delivery', style: TextStyle(color: Colors.white70)),
            ]),
          ),
          Icon(Icons.local_shipping_rounded, color: Colors.white, size: 54),
        ]),
      );
}
