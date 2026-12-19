import '../models/product.dart';

const categories = ['All', 'Footwear', 'Clothing', 'Electronics', 'Groceries', 'Home'];

Product _p(String id, String name, String category, double price, String description,
    {double? oldPrice, double rating = 4.5, int reviews = 0, List<String> sizes = const [], int stock = 12}) {
  final style = categoryStyle(category);
  return Product(
    id: id,
    name: name,
    category: category,
    price: price,
    oldPrice: oldPrice,
    description: description,
    icon: style.$1,
    color: style.$2,
    rating: rating,
    reviews: reviews,
    sizes: sizes,
    stock: stock,
  );
}

/// Sample catalogue used when Firestore is not configured.
final List<Product> demoCatalogue = [
  _p('f1', 'Runner Pro sneakers', 'Footwear', 45, 'Light running shoes with a breathable mesh upper and cushioned sole for daily wear.',
      oldPrice: 60, rating: 4.7, reviews: 128, sizes: ['6', '7', '8', '9', '10', '11']),
  _p('f2', 'Leather school shoes', 'Footwear', 28, 'Durable black leather school shoes with a non slip rubber sole.',
      rating: 4.5, reviews: 342, sizes: ['3', '4', '5', '6', '7', '8']),
  _p('f3', 'Canvas slip ons', 'Footwear', 18, 'Easy everyday canvas slip ons in navy.', rating: 4.2, reviews: 57, sizes: ['5', '6', '7', '8', '9']),
  _p('c1', 'Cotton crew T shirt', 'Clothing', 9.5, 'Soft 100 percent cotton T shirt, made in Zimbabwe.',
      rating: 4.4, reviews: 210, sizes: ['S', 'M', 'L', 'XL']),
  _p('c2', 'Denim jacket', 'Clothing', 35, 'Classic blue denim jacket with button front.', oldPrice: 42, rating: 4.6, reviews: 64, sizes: ['S', 'M', 'L', 'XL']),
  _p('e1', 'Wireless earbuds', 'Electronics', 25, 'Bluetooth 5.3 earbuds with 24 hours battery including the charging case.',
      oldPrice: 32, rating: 4.3, reviews: 189),
  _p('e2', 'Solar power bank 20000 mAh', 'Electronics', 30, 'Charges phones during load shedding, with a built in solar panel and torch.',
      rating: 4.8, reviews: 412, stock: 4),
  _p('g1', 'Mealie meal 10 kg', 'Groceries', 7.5, 'Roller meal, 10 kg bag.', rating: 4.9, reviews: 530, stock: 40),
  _p('g2', 'Cooking oil 2 litres', 'Groceries', 4.2, 'Pure sunflower cooking oil.', rating: 4.7, reviews: 301, stock: 30),
  _p('h1', 'Rechargeable LED lantern', 'Home', 12, 'Bright LED lantern with USB charging, 10 hours of light.', rating: 4.6, reviews: 96),
];
