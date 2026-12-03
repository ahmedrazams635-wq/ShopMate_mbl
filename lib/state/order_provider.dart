import 'package:flutter/foundation.dart';
import '../models/address.dart';
import '../models/cart_item.dart';
import '../models/order.dart';
import '../services/order_repository.dart';
import '../utils/cart_math.dart';

/// Owns order history and simulated status tracking, persisting
/// through [OrderRepository].
class OrderProvider extends ChangeNotifier {
  final OrderRepository repository;
  List<Order> _orders = [];

  OrderProvider(this.repository);

  /// Orders newest-first.
  List<Order> get orders => List.unmodifiable(_orders);

  Future<void> load() async {
    _orders = await repository.load();
    _orders.sort((a, b) => b.placedAt.compareTo(a.placedAt));
    notifyListeners();
  }

  /// Builds and persists a new [Order] from the current cart contents.
  /// Returns the created order. Throws [ArgumentError] if the cart is
  /// empty — callers should prevent reaching checkout with no items.
  Future<Order> placeOrder({
    required List<CartItem> cartItems,
    required ShippingDetails shippingDetails,
  }) async {
    if (cartItems.isEmpty) {
      throw ArgumentError('Cannot place an order with an empty cart');
    }
    final order = Order(
      id: _generateOrderId(),
      placedAt: DateTime.now(),
      lines: cartItems.map(OrderLine.fromCartItem).toList(),
      subtotal: CartMath.subtotal(cartItems),
      shipping: CartMath.shipping(cartItems),
      total: CartMath.total(cartItems),
      shippingDetails: shippingDetails,
      status: OrderStatus.placed,
    );
    _orders.insert(0, order);
    await repository.save(_orders);
    notifyListeners();
    return order;
  }

  /// Advances an order to the next step in the simulated tracking
  /// pipeline (placed -> processing -> shipped -> delivered).
  Future<void> advanceStatus(String orderId) async {
    final index = _orders.indexWhere((o) => o.id == orderId);
    if (index == -1) return;
    final next = _orders[index].status.next;
    if (next == null) return;
    _orders[index] = _orders[index].copyWith(status: next);
    await repository.save(_orders);
    notifyListeners();
  }

  Order? byId(String id) {
    for (final o in _orders) {
      if (o.id == id) return o;
    }
    return null;
  }

  String _generateOrderId() {
    final now = DateTime.now();
    final suffix = now.microsecondsSinceEpoch.remainder(1000000);
    return 'SM${now.year}${now.month.toString().padLeft(2, '0')}'
        '${now.day.toString().padLeft(2, '0')}-$suffix';
  }
}
