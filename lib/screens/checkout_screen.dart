import 'package:flutter/material.dart';
import '../models/address.dart';
import '../state/app_scope.dart';
import '../utils/currency.dart';
import '../widgets/price_summary.dart';
import 'order_confirmation_screen.dart';

/// Shipping/contact form, order summary, and simulated payment
/// confirmation. No real payment service is integrated.
class CheckoutScreen extends StatefulWidget {
  const CheckoutScreen({super.key});

  @override
  State<CheckoutScreen> createState() => _CheckoutScreenState();
}

class _CheckoutScreenState extends State<CheckoutScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _phoneController = TextEditingController();
  final _addressController = TextEditingController();
  final _cityController = TextEditingController();
  final _postalController = TextEditingController();

  bool _isPlacingOrder = false;

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _phoneController.dispose();
    _addressController.dispose();
    _cityController.dispose();
    _postalController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final scope = AppScope.of(context);
    final cart = scope.cart;

    return Scaffold(
      appBar: AppBar(title: const Text('Checkout')),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            Text('Shipping details', style: Theme.of(context).textTheme.titleMedium),
            const SizedBox(height: 12),
            TextFormField(
              controller: _nameController,
              decoration: const InputDecoration(labelText: 'Full name'),
              validator: ShippingValidators.validateName,
              textInputAction: TextInputAction.next,
            ),
            const SizedBox(height: 12),
            TextFormField(
              controller: _emailController,
              decoration: const InputDecoration(labelText: 'Email'),
              keyboardType: TextInputType.emailAddress,
              validator: ShippingValidators.validateEmail,
              textInputAction: TextInputAction.next,
            ),
            const SizedBox(height: 12),
            TextFormField(
              controller: _phoneController,
              decoration: const InputDecoration(labelText: 'Phone number'),
              keyboardType: TextInputType.phone,
              validator: ShippingValidators.validatePhone,
              textInputAction: TextInputAction.next,
            ),
            const SizedBox(height: 12),
            TextFormField(
              controller: _addressController,
              decoration: const InputDecoration(labelText: 'Street address'),
              validator: ShippingValidators.validateAddress,
              textInputAction: TextInputAction.next,
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                Expanded(
                  child: TextFormField(
                    controller: _cityController,
                    decoration: const InputDecoration(labelText: 'City'),
                    validator: ShippingValidators.validateCity,
                    textInputAction: TextInputAction.next,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: TextFormField(
                    controller: _postalController,
                    decoration: const InputDecoration(labelText: 'Postal code'),
                    validator: ShippingValidators.validatePostalCode,
                    textInputAction: TextInputAction.done,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 24),
            Text('Order summary', style: Theme.of(context).textTheme.titleMedium),
            const SizedBox(height: 12),
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: AnimatedBuilder(
                  animation: cart,
                  builder: (context, _) {
                    return Column(
                      children: [
                        ...cart.items.map((item) => Padding(
                              padding: const EdgeInsets.only(bottom: 8),
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  Expanded(
                                    child: Text(
                                      '${item.product.name} ×${item.quantity}',
                                      overflow: TextOverflow.ellipsis,
                                    ),
                                  ),
                                  Text(formatCurrency(item.lineTotal)),
                                ],
                              ),
                            )),
                        const Divider(),
                        PriceSummary(
                          subtotal: cart.subtotal,
                          shipping: cart.shipping,
                          total: cart.total,
                        ),
                      ],
                    );
                  },
                ),
              ),
            ),
            const SizedBox(height: 16),
            Row(
              children: const [
                Icon(Icons.lock_outline, size: 16, color: Colors.grey),
                SizedBox(width: 6),
                Expanded(
                  child: Text(
                    'This is a simulated checkout — no real payment is processed.',
                    style: TextStyle(fontSize: 12, color: Colors.grey),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(16, 8, 16, 12),
          child: FilledButton(
            onPressed: _isPlacingOrder ? null : () => _placeOrder(scope),
            child: _isPlacingOrder
                ? const SizedBox(
                    height: 20,
                    width: 20,
                    child: CircularProgressIndicator(strokeWidth: 2),
                  )
                : AnimatedBuilder(
                    animation: cart,
                    builder: (context, _) =>
                        Text('Place Order · ${formatCurrency(cart.total)}'),
                  ),
          ),
        ),
      ),
    );
  }

  Future<void> _placeOrder(AppScope scope) async {
    if (!_formKey.currentState!.validate()) return;
    if (scope.cart.isEmpty) return;

    setState(() => _isPlacingOrder = true);

    final shippingDetails = ShippingDetails(
      fullName: _nameController.text.trim(),
      email: _emailController.text.trim(),
      phone: _phoneController.text.trim(),
      addressLine: _addressController.text.trim(),
      city: _cityController.text.trim(),
      postalCode: _postalController.text.trim(),
    );

    // Simulate a brief payment-processing delay.
    await Future.delayed(const Duration(milliseconds: 600));

    final order = await scope.orders.placeOrder(
      cartItems: scope.cart.items,
      shippingDetails: shippingDetails,
    );
    await scope.cart.clear();

    if (!mounted) return;
    setState(() => _isPlacingOrder = false);

    Navigator.of(context).pushReplacement(
      MaterialPageRoute(builder: (_) => OrderConfirmationScreen(orderId: order.id)),
    );
  }
}
