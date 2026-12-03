import 'package:flutter/material.dart';
import '../models/order.dart';
import '../state/app_scope.dart';
import '../utils/currency.dart';
import '../widgets/empty_state.dart';
import 'order_details_screen.dart';

/// Order history list with simple status chips.
class OrdersScreen extends StatelessWidget {
  const OrdersScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final orders = AppScope.of(context).orders;

    return Scaffold(
      appBar: AppBar(title: const Text('Order History')),
      body: AnimatedBuilder(
        animation: orders,
        builder: (context, _) {
          if (orders.orders.isEmpty) {
            return const EmptyState(
              icon: Icons.receipt_long_outlined,
              title: 'No orders yet',
              message: 'Orders you place will show up here with live status.',
            );
          }
          return ListView.separated(
            padding: const EdgeInsets.all(16),
            itemCount: orders.orders.length,
            separatorBuilder: (_, __) => const SizedBox(height: 12),
            itemBuilder: (context, index) {
              final order = orders.orders[index];
              return _OrderCard(order: order);
            },
          );
        },
      ),
    );
  }
}

class _OrderCard extends StatelessWidget {
  final Order order;
  const _OrderCard({required this.order});

  Color _statusColor(BuildContext context, OrderStatus status) {
    switch (status) {
      case OrderStatus.placed:
        return Colors.blueGrey;
      case OrderStatus.processing:
        return Colors.orange;
      case OrderStatus.shipped:
        return Colors.indigo;
      case OrderStatus.delivered:
        return Colors.green;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      child: ListTile(
        contentPadding: const EdgeInsets.all(16),
        title: Text('Order #${order.id}',
            style: const TextStyle(fontWeight: FontWeight.w600)),
        subtitle: Padding(
          padding: const EdgeInsets.only(top: 6),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('${order.lines.length} item(s) · ${formatCurrency(order.total)}'),
              const SizedBox(height: 6),
              Chip(
                label: Text(order.status.label),
                labelStyle: const TextStyle(color: Colors.white, fontSize: 12),
                backgroundColor: _statusColor(context, order.status),
                visualDensity: VisualDensity.compact,
                padding: EdgeInsets.zero,
              ),
            ],
          ),
        ),
        trailing: const Icon(Icons.chevron_right),
        onTap: () => Navigator.of(context).push(
          MaterialPageRoute(
            builder: (_) => OrderDetailsScreen(orderId: order.id),
          ),
        ),
      ),
    );
  }
}
