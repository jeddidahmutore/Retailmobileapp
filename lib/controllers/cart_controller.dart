import 'package:get/get.dart';

import '../models/product.dart';

class CartController extends GetxController {
  static const freeDeliveryFrom = 50.0;
  static const deliveryFee = 3.0;

  final items = <CartItem>[].obs;

  int get count => items.fold(0, (n, i) => n + i.quantity);
  double get subtotal => items.fold(0.0, (s, i) => s + i.total);
  double get delivery => items.isEmpty || subtotal >= freeDeliveryFrom ? 0 : deliveryFee;
  double get total => subtotal + delivery;
  double get toFreeDelivery => (freeDeliveryFrom - subtotal).clamp(0, freeDeliveryFrom);

  /// Adds a product, merging with an existing line for the same size.
  /// Returns false when stock would be exceeded.
  bool add(Product product, {String? size, int quantity = 1}) {
    final key = '${product.id}|${size ?? ''}';
    final existing = items.firstWhereOrNull((i) => i.key == key);
    final inCart = items.where((i) => i.product.id == product.id).fold(0, (n, i) => n + i.quantity);
    if (inCart + quantity > product.stock) return false;
    if (existing != null) {
      existing.quantity += quantity;
      items.refresh();
    } else {
      items.add(CartItem(product: product, size: size, quantity: quantity));
    }
    return true;
  }

  void setQuantity(CartItem item, int quantity) {
    if (quantity <= 0) {
      items.remove(item);
    } else if (quantity <= item.product.stock) {
      item.quantity = quantity;
      items.refresh();
    }
  }

  void remove(CartItem item) => items.remove(item);

  void clear() => items.clear();
}
