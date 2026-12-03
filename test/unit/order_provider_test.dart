import 'package:flutter_test/flutter_test.dart';
import 'package:shopmate/data/sample_products.dart';
import 'package:shopmate/models/address.dart';
import 'package:shopmate/models/cart_item.dart';
import 'package:shopmate/models/order.dart';
import 'package:shopmate/services/order_repository.dart';
import 'package:shopmate/services/storage_service.dart';
import 'package:shopmate/state/order_provider.dart';
import 'package:shopmate/utils/cart_math.dart';

ShippingDetails _sampleShipping() => const ShippingDetails(
      fullName: 'Jamie Rivera',
      email: 'jamie@example.com',
      phone: '555-123-4567',
      addressLine: '123 Maple Street',
      city: 'Springfield',
      postalCode: '94103',
    );

void main() {
  group('OrderProvider.placeOrder', () {
    test('throws when the cart is empty', () async {
      final provider = OrderProvider(OrderRepository(InMemoryStore()));
      expect(
        () => provider.placeOrder(cartItems: [], shippingDetails: _sampleShipping()),
        throwsArgumentError,
      );
    });

    test('creates an order with matching totals and placed status', () async {
      final provider = OrderProvider(OrderRepository(InMemoryStore()));
      final cartItems = [
        CartItem(product: sampleProducts[0], quantity: 2),
        CartItem(product: sampleProducts[1], quantity: 1),
      ];

      final order = await provider.placeOrder(
        cartItems: cartItems,
        shippingDetails: _sampleShipping(),
      );

      expect(order.status, OrderStatus.placed);
      expect(order.lines.length, 2);
      expect(order.subtotal, closeTo(CartMath.subtotal(cartItems), 0.001));
      expect(order.total, closeTo(CartMath.total(cartItems), 0.001));
      expect(provider.orders.first.id, order.id);
    });

    test('generates unique order ids for consecutive orders', () async {
      final provider = OrderProvider(OrderRepository(InMemoryStore()));
      final cartItems = [CartItem(product: sampleProducts[0])];

      final first = await provider.placeOrder(
        cartItems: cartItems,
        shippingDetails: _sampleShipping(),
      );
      final second = await provider.placeOrder(
        cartItems: cartItems,
        shippingDetails: _sampleShipping(),
      );

      expect(first.id == second.id, isFalse);
    });

    test('orders persist and reload newest-first', () async {
      final store = InMemoryStore();
      final provider = OrderProvider(OrderRepository(store));
      final cartItems = [CartItem(product: sampleProducts[0])];

      await provider.placeOrder(cartItems: cartItems, shippingDetails: _sampleShipping());
      await Future.delayed(const Duration(milliseconds: 2));
      final second = await provider.placeOrder(
        cartItems: cartItems,
        shippingDetails: _sampleShipping(),
      );

      final reloaded = OrderProvider(OrderRepository(store));
      await reloaded.load();
      expect(reloaded.orders.length, 2);
      expect(reloaded.orders.first.id, second.id);
    });
  });

  group('OrderProvider.advanceStatus', () {
    test('moves an order through the full pipeline in order', () async {
      final provider = OrderProvider(OrderRepository(InMemoryStore()));
      final cartItems = [CartItem(product: sampleProducts[0])];
      final order = await provider.placeOrder(
        cartItems: cartItems,
        shippingDetails: _sampleShipping(),
      );

      await provider.advanceStatus(order.id);
      expect(provider.byId(order.id)!.status, OrderStatus.processing);

      await provider.advanceStatus(order.id);
      expect(provider.byId(order.id)!.status, OrderStatus.shipped);

      await provider.advanceStatus(order.id);
      expect(provider.byId(order.id)!.status, OrderStatus.delivered);
    });

    test('does nothing once an order is already delivered', () async {
      final provider = OrderProvider(OrderRepository(InMemoryStore()));
      final cartItems = [CartItem(product: sampleProducts[0])];
      final order = await provider.placeOrder(
        cartItems: cartItems,
        shippingDetails: _sampleShipping(),
      );

      for (var i = 0; i < 5; i++) {
        await provider.advanceStatus(order.id);
      }
      expect(provider.byId(order.id)!.status, OrderStatus.delivered);
    });

    test('does nothing for an unknown order id', () async {
      final provider = OrderProvider(OrderRepository(InMemoryStore()));
      await provider.advanceStatus('does-not-exist');
      expect(provider.orders, isEmpty);
    });
  });
}
