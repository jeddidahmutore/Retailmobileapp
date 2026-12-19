import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../controllers/cart_controller.dart';
import '../controllers/order_controller.dart';
import '../theme.dart';
import '../widgets/summary_row.dart';

const paymentMethods = ['EcoCash', 'Visa or Mastercard', 'Cash on delivery'];
const cities = ['Mutare', 'Harare', 'Bulawayo', 'Gweru', 'Masvingo'];

/// Validates a Zimbabwean mobile number such as 0771234567 or +263771234567.
bool isValidZimPhone(String input) {
  final digits = input.replaceAll(RegExp(r'[\s()]'), '');
  return RegExp(r'^(\+263|0)7[1378]\d{7}$').hasMatch(digits);
}

class CheckoutScreen extends StatefulWidget {
  const CheckoutScreen({super.key});

  @override
  State<CheckoutScreen> createState() => _CheckoutScreenState();
}

class _CheckoutScreenState extends State<CheckoutScreen> {
  final _form = GlobalKey<FormState>();
  final _name = TextEditingController(text: 'Tendai Moyo');
  final _phone = TextEditingController(text: '0771234567');
  final _address = TextEditingController(text: '148 Herbert Chitepo Street');
  String city = cities.first;
  String payment = paymentMethods.first;
  bool placing = false;

  @override
  void dispose() {
    _name.dispose();
    _phone.dispose();
    _address.dispose();
    super.dispose();
  }

  Future<void> _place() async {
    final cart = Get.find<CartController>();
    if (cart.items.isEmpty || !_form.currentState!.validate()) return;
    setState(() => placing = true);
    await Future<void>.delayed(const Duration(milliseconds: 600));
    final order = Get.find<OrderController>().place(
      cart: cart,
      customer: _name.text.trim(),
      phone: _phone.text.trim(),
      address: _address.text.trim(),
      city: city,
      payment: payment,
    );
    Get.offAllNamed('/order/${order.id}?placed=1');
  }

  @override
  Widget build(BuildContext context) {
    final cart = Get.find<CartController>();
    return Scaffold(
      appBar: AppBar(
        title: const Text('Checkout'),
        leading: IconButton(icon: const Icon(Icons.arrow_back), onPressed: () => Get.offAllNamed('/cart')),
      ),
      body: Form(
        key: _form,
        child: ListView(padding: const EdgeInsets.all(16), children: [
          const _Heading('Delivery details'),
          TextFormField(
            controller: _name,
            decoration: const InputDecoration(labelText: 'Full name', prefixIcon: Icon(Icons.person_outline)),
            validator: (v) => (v == null || v.trim().length < 3) ? 'Enter your full name' : null,
          ),
          const SizedBox(height: 12),
          TextFormField(
            controller: _phone,
            keyboardType: TextInputType.phone,
            decoration: const InputDecoration(labelText: 'Mobile number', prefixIcon: Icon(Icons.phone_outlined)),
            validator: (v) => isValidZimPhone(v ?? '') ? null : 'Enter a valid Zimbabwe mobile number',
          ),
          const SizedBox(height: 12),
          TextFormField(
            controller: _address,
            decoration: const InputDecoration(labelText: 'Street address', prefixIcon: Icon(Icons.home_outlined)),
            validator: (v) => (v == null || v.trim().length < 5) ? 'Enter your street address' : null,
          ),
          const SizedBox(height: 12),
          DropdownButtonFormField<String>(
            initialValue: city,
            decoration: const InputDecoration(labelText: 'City', prefixIcon: Icon(Icons.location_city_outlined)),
            items: [for (final c in cities) DropdownMenuItem(value: c, child: Text(c))],
            onChanged: (v) => setState(() => city = v ?? city),
          ),
          const SizedBox(height: 20),
          const _Heading('Payment'),
          Card(
            child: RadioGroup<String>(
              groupValue: payment,
              onChanged: (v) => setState(() => payment = v ?? payment),
              child: Column(children: [
                for (final m in paymentMethods)
                  RadioListTile<String>(
                    value: m,
                    title: Text(m),
                    secondary: Icon(switch (m) {
                      'EcoCash' => Icons.phone_android,
                      'Cash on delivery' => Icons.payments_outlined,
                      _ => Icons.credit_card,
                    }),
                  ),
              ]),
            ),
          ),
          const SizedBox(height: 20),
          const _Heading('Order summary'),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(14),
              child: Obx(() => Column(children: [
                    for (final i in cart.items) SummaryRow('${i.quantity} x ${i.product.name}', money.format(i.total)),
                    const Divider(),
                    SummaryRow('Delivery', cart.delivery == 0 ? 'Free' : money.format(cart.delivery)),
                    SummaryRow('Total', money.format(cart.total), bold: true),
                  ])),
            ),
          ),
        ]),
      ),
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(16, 8, 16, 12),
          child: Obx(() => FilledButton(
                key: const Key('place-order'),
                onPressed: placing || cart.items.isEmpty ? null : _place,
                child: placing
                    ? const SizedBox(width: 22, height: 22, child: CircularProgressIndicator(strokeWidth: 2.5, color: Colors.white))
                    : Text('Place order  ·  ${money.format(cart.total)}'),
              )),
        ),
      ),
    );
  }
}

class _Heading extends StatelessWidget {
  const _Heading(this.text);
  final String text;

  @override
  Widget build(BuildContext context) => Padding(
        padding: const EdgeInsets.only(bottom: 10),
        child: Text(text, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w800, color: Brand.dark)),
      );
}
