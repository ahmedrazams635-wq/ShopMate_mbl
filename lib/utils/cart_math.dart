import '../models/cart_item.dart';

/// Pure cart arithmetic, kept outside the provider so it's trivially
/// unit-testable and has a single source of truth for every total
/// shown across the cart and checkout screens.
class CartMath {
  CartMath._();

  static const double freeShippingThreshold = 75.0;
  static const double flatShippingRate = 6.99;

  static double subtotal(List<CartItem> items) =>
      items.fold(0.0, (sum, item) => sum + item.lineTotal);

  static int totalQuantity(List<CartItem> items) =>
      items.fold(0, (sum, item) => sum + item.quantity);

  static double shipping(List<CartItem> items) {
    if (items.isEmpty) return 0.0;
    return subtotal(items) >= freeShippingThreshold ? 0.0 : flatShippingRate;
  }

  static double total(List<CartItem> items) =>
      subtotal(items) + shipping(items);

  /// How much more the shopper needs to add to the cart to unlock
  /// free shipping, or 0 if they've already qualified.
  static double remainingForFreeShipping(List<CartItem> items) {
    final remaining = freeShippingThreshold - subtotal(items);
    return remaining > 0 ? remaining : 0.0;
  }
}
