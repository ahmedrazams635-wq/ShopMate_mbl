import 'package:flutter/material.dart';
import 'screens/root_shell.dart';
import 'services/cart_repository.dart';
import 'services/order_repository.dart';
import 'services/settings_repository.dart';
import 'services/storage_service.dart';
import 'services/wishlist_repository.dart';
import 'state/app_scope.dart';
import 'state/cart_provider.dart';
import 'state/order_provider.dart';
import 'state/product_provider.dart';
import 'state/theme_provider.dart';
import 'state/wishlist_provider.dart';
import 'utils/app_theme.dart';

void main() {
  runApp(const ShopMateApp());
}

/// Root widget: builds the long-lived providers once, loads their
/// persisted state, then hands them down through [AppScope].
class ShopMateApp extends StatefulWidget {
  const ShopMateApp({super.key});

  @override
  State<ShopMateApp> createState() => _ShopMateAppState();
}

class _ShopMateAppState extends State<ShopMateApp> {
  final KeyValueStore _store = SharedPreferencesStore();

  late final ProductProvider _products = ProductProvider();
  late final CartProvider _cart = CartProvider(CartRepository(_store));
  late final WishlistProvider _wishlist =
      WishlistProvider(WishlistRepository(_store));
  late final OrderProvider _orders = OrderProvider(OrderRepository(_store));
  late final ThemeProvider _theme = ThemeProvider(SettingsRepository(_store));

  bool _ready = false;

  @override
  void initState() {
    super.initState();
    _bootstrap();
  }

  Future<void> _bootstrap() async {
    await Future.wait([
      _cart.load(_products.catalog),
      _wishlist.load(),
      _orders.load(),
      _theme.load(),
    ]);
    if (mounted) setState(() => _ready = true);
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _theme,
      builder: (context, _) {
        return MaterialApp(
          title: 'ShopMate',
          debugShowCheckedModeBanner: false,
          theme: AppTheme.light(),
          darkTheme: AppTheme.dark(),
          themeMode: _theme.mode,
          home: !_ready
              ? const _SplashScreen()
              : AppScope(
                  products: _products,
                  cart: _cart,
                  wishlist: _wishlist,
                  orders: _orders,
                  theme: _theme,
                  child: const RootShell(),
                ),
        );
      },
    );
  }
}

class _SplashScreen extends StatelessWidget {
  const _SplashScreen();

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.shopping_bag_rounded, size: 56, color: Colors.blue),
            SizedBox(height: 16),
            CircularProgressIndicator(),
          ],
        ),
      ),
    );
  }
}
