import 'package:flutter/material.dart';
import '../models/order.dart';
import '../state/app_scope.dart';
import '../utils/currency.dart';

/// Order detail + simple status tracker. Includes a dev-only "Advance
/// status" action so the simulated pipeline can be demonstrated
/// without a real backend driving it.
class OrderDetailsScreen extends StatelessWidget {
  final String orderId;
  const OrderDetailsScreen({super.key, required this.orderId});

  @override
  Widget build(BuildContext context) {
    final orders = AppScope.of(context).orders;

    return Scaffold(
      appBar: AppBar(title: const Text('Order Details')),
      body: AnimatedBuilder(
        animation: orders,
        builder: (context, _) {
          final order = orders.byId(orderId);
          if (order == null) {
            return const Center(child: Text('Order not found.'));
          }
          return ListView(
            padding: const EdgeInsets.all(16),
            children: [
              Text('Order #${order.id}',
                  style: Theme.of(context).textTheme.titleLarge),
              Text(
                _formatDate(order.placedAt),
                style: Theme.of(context).textTheme.bodySmall,
              ),
              const SizedBox(height: 20),
              _StatusTracker(status: order.status),
              const SizedBox(height: 24),
              Text('Items', style: Theme.of(context).textTheme.titleMedium),
              const SizedBox(height: 8),
              ...order.lines.map((line) => Padding(
                    padding: const EdgeInsets.only(bottom: 10),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Expanded(
                          child: Text(
                            '${line.productName} ×${line.quantity}'
                            '${line.selectedSize != null ? ' · ${line.selectedSize}' : ''}'
                            '${line.selectedColor != null ? ' · ${line.selectedColor}' : ''}',
                          ),
                        ),
                        Text(formatCurrency(line.lineTotal)),
                      ],
                    ),
                  )),
              const Divider(height: 32),
              _summaryRow(context, 'Subtotal', formatCurrency(order.subtotal)),
              _summaryRow(
                context,
                'Shipping',
                order.shipping == 0 ? 'Free' : formatCurrency(order.shipping),
              ),
              _summaryRow(context, 'Total', formatCurrency(order.total), bold: true),
              const SizedBox(height: 24),
              Text('Shipping to', style: Theme.of(context).textTheme.titleMedium),
              const SizedBox(height: 8),
              Text(order.shippingDetails.fullName),
              Text(order.shippingDetails.addressLine),
              Text('${order.shippingDetails.city}, ${order.shippingDetails.postalCode}'),
              Text(order.shippingDetails.phone),
              if (order.status != OrderStatus.delivered) ...[
                const SizedBox(height: 32),
                OutlinedButton.icon(
                  icon: const Icon(Icons.local_shipping_outlined),
                  label: Text('Simulate: mark as ${order.status.next!.label}'),
                  onPressed: () => orders.advanceStatus(order.id),
                ),
              ],
            ],
          );
        },
      ),
    );
  }

  Widget _summaryRow(BuildContext context, String label, String value,
      {bool bold = false}) {
    final style = bold
        ? Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold)
        : Theme.of(context).textTheme.bodyMedium;
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [Text(label, style: style), Text(value, style: style)],
      ),
    );
  }

  String _formatDate(DateTime date) {
    const months = [
      'Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun',
      'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec',
    ];
    return '${months[date.month - 1]} ${date.day}, ${date.year} · '
        '${date.hour.toString().padLeft(2, '0')}:${date.minute.toString().padLeft(2, '0')}';
  }
}

class _StatusTracker extends StatelessWidget {
  final OrderStatus status;
  const _StatusTracker({required this.status});

  @override
  Widget build(BuildContext context) {
    final steps = OrderStatus.values;
    final currentIndex = steps.indexOf(status);
    final scheme = Theme.of(context).colorScheme;

    return Row(
      children: List.generate(steps.length * 2 - 1, (i) {
        if (i.isOdd) {
          final stepIndex = i ~/ 2;
          final isComplete = stepIndex < currentIndex;
          return Expanded(
            child: Container(
              height: 3,
              color: isComplete ? scheme.primary : scheme.outlineVariant,
            ),
          );
        }
        final stepIndex = i ~/ 2;
        final isActive = stepIndex <= currentIndex;
        return Column(
          children: [
            CircleAvatar(
              radius: 14,
              backgroundColor: isActive ? scheme.primary : scheme.surfaceContainerHighest,
              child: Icon(
                isActive ? Icons.check : Icons.circle,
                size: isActive ? 16 : 8,
                color: isActive ? Colors.white : scheme.outline,
              ),
            ),
            const SizedBox(height: 4),
            SizedBox(
              width: 64,
              child: Text(
                steps[stepIndex].label,
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.labelSmall,
              ),
            ),
          ],
        );
      }),
    );
  }
}
