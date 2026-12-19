import 'package:flutter_test/flutter_test.dart';
import 'package:musika/controllers/cart_controller.dart';
import 'package:musika/controllers/order_controller.dart';
import 'package:musika/controllers/shop_controller.dart';
import 'package:musika/data/catalogue.dart';
import 'package:musika/data/product_repository.dart';
import 'package:musika/models/product.dart';
import 'package:musika/screens/checkout_screen.dart';

Product byId(String id) => demoCatalogue.firstWhere((p) => p.id == id);

void main() {
  group('Cart', () {
    test('merges the same product and size into one line', () {
      final cart = CartController();
      cart.add(byId('f1'), size: '9');
      cart.add(byId('f1'), size: '9', quantity: 2);
      cart.add(byId('f1'), size: '10');
      expect(cart.items.length, 2);
      expect(cart.count, 4);
      expect(cart.subtotal, 45 * 4);
    });

    test('refuses to go over stock', () {
      final cart = CartController();
      final bank = byId('e2'); // 4 in stock
      expect(cart.add(bank, quantity: 3), isTrue);
      expect(cart.add(bank, quantity: 2), isFalse);
      expect(cart.count, 3);
    });

    test('charges delivery below US\$50 and waives it above', () {
      final cart = CartController();
      cart.add(byId('g2'));
      expect(cart.delivery, CartController.deliveryFee);
      expect(cart.total, closeTo(4.2 + 3, 1e-9));
      cart.add(byId('f1'), size: '8'); // 49.20, still just under
      expect(cart.delivery, CartController.deliveryFee);
      cart.add(byId('g2')); // 53.40
      expect(cart.subtotal, greaterThanOrEqualTo(50));
      expect(cart.delivery, 0);
    });

    test('setting quantity to zero removes the line', () {
      final cart = CartController();
      cart.add(byId('c1'), size: 'M');
      cart.setQuantity(cart.items.first, 0);
      expect(cart.items, isEmpty);
      expect(cart.delivery, 0);
    });
  });

  test('placing an order copies the items, keeps the total and empties the cart', () {
    final cart = CartController()..add(byId('g1'), quantity: 2);
    final orders = OrderController();
    final order = orders.place(
      cart: cart,
      customer: 'Tendai Moyo',
      phone: '0771234567',
      address: '1 Main Street',
      city: 'Mutare',
      payment: 'EcoCash',
    );
    expect(cart.items, isEmpty);
    expect(order.itemCount, 2);
    expect(order.total, 15 + 3);
    expect(order.status, OrderStatus.placed);
    orders.advance(order);
    expect(order.status, OrderStatus.packed);
  });

  test('validates Zimbabwe mobile numbers', () {
    expect(isValidZimPhone('0771234567'), isTrue);
    expect(isValidZimPhone('+263 71 234 5678'), isTrue);
    expect(isValidZimPhone('0242123456'), isFalse);
    expect(isValidZimPhone('07712'), isFalse);
  });

  test('shop filters by category and search text', () async {
    final shop = ShopController(DemoProductRepository());
    await shop.load();
    shop.category.value = 'Footwear';
    expect(shop.visible.every((p) => p.category == 'Footwear'), isTrue);
    shop.category.value = 'All';
    shop.query.value = 'solar';
    expect(shop.visible.single.id, 'e2');
    expect(shop.deals.every((p) => p.onSale), isTrue);
  });
}
