import 'package:flutter/material.dart';
import '../state/app_scope.dart';

/// Theme preference and basic app preferences.
class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = AppScope.of(context).theme;

    return Scaffold(
      appBar: AppBar(title: const Text('Settings')),
      body: AnimatedBuilder(
        animation: theme,
        builder: (context, _) {
          return ListView(
            children: [
              const Padding(
                padding: EdgeInsets.fromLTRB(16, 16, 16, 8),
                child: Text('APPEARANCE', style: TextStyle(fontWeight: FontWeight.w600)),
              ),
              RadioListTile<ThemeMode>(
                title: const Text('Light'),
                value: ThemeMode.light,
                groupValue: theme.mode,
                onChanged: (mode) => theme.setMode(mode!),
              ),
              RadioListTile<ThemeMode>(
                title: const Text('Dark'),
                value: ThemeMode.dark,
                groupValue: theme.mode,
                onChanged: (mode) => theme.setMode(mode!),
              ),
              RadioListTile<ThemeMode>(
                title: const Text('System default'),
                value: ThemeMode.system,
                groupValue: theme.mode,
                onChanged: (mode) => theme.setMode(mode!),
              ),
              const Divider(),
              const Padding(
                padding: EdgeInsets.fromLTRB(16, 16, 16, 8),
                child: Text('ABOUT', style: TextStyle(fontWeight: FontWeight.w600)),
              ),
              const ListTile(
                leading: Icon(Icons.shopping_bag_outlined),
                title: Text('ShopMate'),
                subtitle: Text('Version 1.0.0 · Portfolio project'),
              ),
              const ListTile(
                leading: Icon(Icons.info_outline),
                title: Text('No real payments or accounts'),
                subtitle: Text(
                  'ShopMate stores your cart, wishlist, and orders locally '
                  'on this device only.',
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
