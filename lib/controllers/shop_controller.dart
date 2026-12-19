import 'package:get/get.dart';

import '../data/product_repository.dart';
import '../models/product.dart';

class ShopController extends GetxController {
  ShopController(this.repository);

  final ProductRepository repository;
  final products = <Product>[].obs;
  final category = 'All'.obs;
  final query = ''.obs;
  final loading = true.obs;
  final error = RxnString();

  @override
  void onInit() {
    super.onInit();
    load();
  }

  Future<void> load() async {
    loading.value = true;
    error.value = null;
    try {
      products.assignAll(await repository.fetchProducts());
    } catch (e) {
      error.value = 'Could not load products: $e';
    } finally {
      loading.value = false;
    }
  }

  List<Product> get visible {
    final q = query.value.trim().toLowerCase();
    return products.where((p) {
      final inCategory = category.value == 'All' || p.category == category.value;
      final matches = q.isEmpty || p.name.toLowerCase().contains(q) || p.category.toLowerCase().contains(q);
      return inCategory && matches;
    }).toList();
  }

  List<Product> get deals => products.where((p) => p.onSale).toList();

  Product? byId(String id) => products.firstWhereOrNull((p) => p.id == id);
}
