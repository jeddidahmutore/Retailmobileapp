import 'controllers/cart_controller.dart';
import 'controllers/order_controller.dart';
import 'data/catalogue.dart';
import 'models/product.dart';

/// Fills the cart and order history with sample data. Used when the app is
/// opened with `demo=1` in the URL, so every page can be screenshotted.
void seedDemo(CartController cart, OrderController orders) {
  Product p(String id) => demoCatalogue.firstWhere((x) => x.id == id);
  final now = DateTime.now();

  void past(String id, List<(String, String?, int)> lines, OrderStatus status, int daysAgo, String payment) {
    final temp = CartController();
    for (final (pid, size, qty) in lines) {
      temp.add(p(pid), size: size, quantity: qty);
    }
    final order = orders.place(
      cart: temp,
      id: id,
      customer: 'Tendai Moyo',
      phone: '0771234567',
      address: '148 Herbert Chitepo Street',
      city: 'Mutare',
      payment: payment,
      placedAt: now.subtract(Duration(days: daysAgo, hours: 3)),
    );
    order.status = status;
  }

  past('MSK187020', [('g1', null, 2), ('g2', null, 1)], OrderStatus.delivered, 12, 'Cash on delivery');
  past('MSK198342', [('e2', null, 1), ('c1', 'M', 2)], OrderStatus.outForDelivery, 1, 'Visa or Mastercard');
  past('MSK204811', [('f1', '9', 1), ('h1', null, 1)], OrderStatus.placed, 0, 'EcoCash');
  orders.orders.refresh();

  cart.add(p('f2'), size: '7', quantity: 1);
  cart.add(p('e1'));
  cart.add(p('g2'), quantity: 2);
}
