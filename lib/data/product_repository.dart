import 'package:cloud_firestore/cloud_firestore.dart';

import '../models/product.dart';
import 'catalogue.dart';

/// Source of products. The app uses Firestore when Firebase is configured and
/// falls back to the bundled demo catalogue otherwise.
abstract class ProductRepository {
  String get sourceName;
  Future<List<Product>> fetchProducts();
}

class DemoProductRepository implements ProductRepository {
  @override
  String get sourceName => 'Demo catalogue';

  @override
  Future<List<Product>> fetchProducts() async => demoCatalogue;
}

class FirestoreProductRepository implements ProductRepository {
  FirestoreProductRepository(this._db);
  final FirebaseFirestore _db;

  @override
  String get sourceName => 'Cloud Firestore';

  @override
  Future<List<Product>> fetchProducts() async {
    final snap = await _db.collection('products').orderBy('name').get();
    return [for (final d in snap.docs) Product.fromMap(d.id, d.data())];
  }
}
