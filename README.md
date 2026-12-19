# Musika: retail shopping app

[![CI](https://github.com/jephtahmutore/Retailmobileapp/actions/workflows/ci.yml/badge.svg)](https://github.com/jephtahmutore/Retailmobileapp/actions/workflows/ci.yml)

Musika ("market" in Shona) is a Flutter shopping app for a Zimbabwean retailer. Customers browse a catalogue of footwear, clothing, electronics, groceries and home goods, add items to a cart, check out with EcoCash, card or cash on delivery, and follow their order until it is delivered.

Built with **Flutter**, **GetX** for state and routing, and **Cloud Firestore** as an optional product backend.

## Screens

Taken automatically by CI from the web build on every push.

| Shop | Product | Cart | Checkout |
|---|---|---|---|
| ![Shop](docs/screenshots/01_shop.png) | ![Product](docs/screenshots/02_product.png) | ![Cart](docs/screenshots/03_cart.png) | ![Checkout](docs/screenshots/04_checkout.png) |

| Order placed | Order tracking | My orders | Account |
|---|---|---|---|
| ![Order placed](docs/screenshots/05_order_placed.png) | ![Tracking](docs/screenshots/06_order_tracking.png) | ![Orders](docs/screenshots/07_orders.png) | ![Account](docs/screenshots/08_account.png) |

## Features

* **Catalogue** with search, category filters, sale badges, ratings and stock levels
* **Product page** with size picker, quantity stepper and low stock warning
* **Cart** that merges repeat items, enforces stock limits, and charges US$3 delivery below US$50 (free above)
* **Checkout** with form validation, including Zimbabwe mobile number checks (`077`, `078`, `071`, `073`, or `+263`)
* **Payment choice**: EcoCash, Visa or Mastercard, or cash on delivery
* **Order tracking** through placed, packed, out for delivery and delivered
* **Data source switch**: bundled demo catalogue by default, Cloud Firestore when configured

## Project structure

```
lib/
  main.dart                 app, routes and dependency setup
  models/product.dart       Product, CartItem, Order, OrderStatus
  data/                     demo catalogue and repositories (demo, Firestore)
  controllers/              ShopController, CartController, OrderController (GetX)
  screens/                  shop, product, cart, checkout, orders, order detail, account
  widgets/                  product card, product art, summary rows
  demo_seed.dart            sample cart and orders for demo mode
test/                       unit tests for cart, orders, validation; widget tests
tool/screenshots.mjs        Playwright script that captures every page
```

## Run it

```bash
flutter create --platforms=android,ios,web .   # only if the platform folders are missing
flutter pub get
flutter run                                    # phone or emulator
flutter run -d chrome                          # browser
flutter test
```

Open the web build with `#/?demo=1` in the URL to start with a filled cart and order history.

### Using Cloud Firestore

1. Run `flutterfire configure` to connect a Firebase project.
2. Add documents to a `products` collection with fields `name`, `category`, `price`, `oldPrice` (optional), `description`, `rating`, `reviews`, `sizes`, `stock`.
3. Run with `flutter run --dart-define=USE_FIREBASE=true`.

If Firebase cannot start, the app falls back to the demo catalogue. The Account screen shows which source is in use.

## Notes

* Payments are simulated. A real EcoCash integration would call the EcoCash merchant API from a server, never from the app.
* Product data, customer details and orders in demo mode are sample data.

## Licence

MIT, see [LICENSE](LICENSE).
