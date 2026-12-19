import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get/get.dart';
import 'package:musika/controllers/cart_controller.dart';
import 'package:musika/data/product_repository.dart';
import 'package:musika/main.dart';

void main() {
  tearDown(Get.reset);

  testWidgets('browse, add to cart and see the badge', (tester) async {
    tester.view.physicalSize = const Size(1080, 2340);
    tester.view.devicePixelRatio = 2.6;
    addTearDown(tester.view.reset);

    await tester.pumpWidget(MusikaApp(repository: DemoProductRepository()));
    await tester.pumpAndSettle();

    expect(find.text('Musika'), findsOneWidget);
    expect(find.text('Runner Pro sneakers'), findsOneWidget);

    await tester.tap(find.text('Runner Pro sneakers'));
    await tester.pumpAndSettle();
    expect(find.text('Size'), findsOneWidget);

    await tester.tap(find.byKey(const Key('add-to-cart')));
    await tester.pump();
    expect(Get.find<CartController>().count, 1);
    expect(find.text('Runner Pro sneakers added to cart'), findsOneWidget);
  });

  testWidgets('empty cart shows a prompt to start shopping', (tester) async {
    await tester.pumpWidget(MusikaApp(repository: DemoProductRepository()));
    await tester.pumpAndSettle();
    Get.offAllNamed('/cart');
    await tester.pumpAndSettle();
    expect(find.text('Your cart is empty'), findsOneWidget);
  });
}
