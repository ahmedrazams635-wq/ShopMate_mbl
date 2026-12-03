import 'package:flutter/material.dart';
import '../state/app_scope.dart';
import 'orders_screen.dart';
import 'settings_screen.dart';

/// Account hub linking to order history and settings — a lightweight
/// stand-in for a profile screen since this app has no authentication.
class AccountScreen extends StatelessWidget {
  const AccountScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final orders = AppScope.of(context).orders;

    return Scaffold(
      appBar: AppBar(title: const Text('Account')),
      body: ListView(
        children: [
          const SizedBox(height: 8),
          const CircleAvatar(
            radius: 36,
            child: Icon(Icons.person, size: 36),
          ),
          const SizedBox(height: 12),
          const Center(
            child: Text('Guest Shopper',
                style: TextStyle(fontWeight: FontWeight.w600, fontSize: 16)),
          ),
          const SizedBox(height: 24),
          const Divider(height: 1),
          AnimatedBuilder(
            animation: orders,
            builder: (context, _) => ListTile(
              leading: const Icon(Icons.receipt_long_outlined),
              title: const Text('Order History'),
              subtitle: Text('${orders.orders.length} order(s)'),
              trailing: const Icon(Icons.chevron_right),
              onTap: () => Navigator.of(context).push(
                MaterialPageRoute(builder: (_) => const OrdersScreen()),
              ),
            ),
          ),
          ListTile(
            leading: const Icon(Icons.settings_outlined),
            title: const Text('Settings'),
            trailing: const Icon(Icons.chevron_right),
            onTap: () => Navigator.of(context).push(
              MaterialPageRoute(builder: (_) => const SettingsScreen()),
            ),
          ),
        ],
      ),
    );
  }
}
