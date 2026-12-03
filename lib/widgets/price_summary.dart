import 'package:flutter/material.dart';
import '../utils/currency.dart';

/// Subtotal / shipping / total breakdown shown on the cart and
/// checkout screens.
class PriceSummary extends StatelessWidget {
  final double subtotal;
  final double shipping;
  final double total;

  const PriceSummary({
    super.key,
    required this.subtotal,
    required this.shipping,
    required this.total,
  });

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        _row(context, 'Subtotal', formatCurrency(subtotal)),
        const SizedBox(height: 6),
        _row(
          context,
          'Shipping',
          shipping == 0 ? 'Free' : formatCurrency(shipping),
        ),
        const Divider(height: 24),
        _row(
          context,
          'Total',
          formatCurrency(total),
          style: textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold),
        ),
      ],
    );
  }

  Widget _row(BuildContext context, String label, String value,
      {TextStyle? style}) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(label, style: style ?? Theme.of(context).textTheme.bodyMedium),
        Text(value, style: style ?? Theme.of(context).textTheme.bodyMedium),
      ],
    );
  }
}
