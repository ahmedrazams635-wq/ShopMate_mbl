import 'package:flutter/material.dart';
import 'cart_provider.dart';
import 'order_provider.dart';
import 'product_provider.dart';
import 'theme_provider.dart';
import 'wishlist_provider.dart';

/// Hands the app's long-lived [ChangeNotifier]s down the widget tree
/// without pulling in a state-management package: this just wraps
/// built-in [InheritedWidget]. The notifiers themselves are stable
/// across rebuilds — widgets that need to react to changes wrap the
/// parts they display in [ListenableBuilder] (or [AnimatedBuilder])
/// listening to the specific notifier they care about.
class AppScope extends InheritedWidget {
  final ProductProvider products;
  final CartProvider cart;
  final WishlistProvider wishlist;
  final OrderProvider orders;
  final ThemeProvider theme;

  const AppScope({
    super.key,
    required this.products,
    required this.cart,
    required this.wishlist,
    required this.orders,
    required this.theme,
    required super.child,
  });

  static AppScope of(BuildContext context) {
    final scope = context.dependOnInheritedWidgetOfExactType<AppScope>();
    assert(scope != null, 'No AppScope found in context');
    return scope!;
  }

  @override
  bool updateShouldNotify(AppScope oldWidget) => false;
}
