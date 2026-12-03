import 'package:flutter_test/flutter_test.dart';
import 'package:shopmate/data/sample_products.dart';
import 'package:shopmate/services/cart_repository.dart';
import 'package:shopmate/services/storage_service.dart';
import 'package:shopmate/state/cart_provider.dart';

void main() {
  late CartProvider cart;
  final catalog = sampleProducts;

  setUp(() async {
    cart = CartProvider(CartRepository(InMemoryStore()));
    await cart.load(catalog);
  });

  group('CartProvider', () {
    test('starts empty after loading with no persisted data', () {
      expect(cart.isEmpty, isTrue);
      expect(cart.totalQuantity, 0);
    });

    test('addProduct adds a new line item', () async {
      await cart.addProduct(catalog[0]);
      expect(cart.items.length, 1);
      expect(cart.items.first.quantity, 1);
    });

    test('adding the same product+variant twice merges quantities', () async {
      await cart.addProduct(catalog[0], size: '9', color: 'Black');
      await cart.addProduct(catalog[0], quantity: 2, size: '9', color: 'Black');
      expect(cart.items.length, 1);
      expect(cart.items.first.quantity, 3);
    });

    test('adding the same product with a different variant creates a new line', () async {
      await cart.addProduct(catalog[0], size: '9');
      await cart.addProduct(catalog[0], size: '10');
      expect(cart.items.length, 2);
    });

    test('updateQuantity changes an existing line quantity', () async {
      await cart.addProduct(catalog[0]);
      await cart.updateQuantity(cart.items.first, 5);
      expect(cart.items.first.quantity, 5);
    });

    test('updateQuantity to zero removes the item', () async {
      await cart.addProduct(catalog[0]);
      await cart.updateQuantity(cart.items.first, 0);
      expect(cart.isEmpty, isTrue);
    });

    test('removeItem removes only the matching line', () async {
      await cart.addProduct(catalog[0]);
      await cart.addProduct(catalog[1]);
      await cart.removeItem(cart.items.first);
      expect(cart.items.length, 1);
      expect(cart.items.first.product.id, catalog[1].id);
    });

    test('clear empties the cart and persistence', () async {
      await cart.addProduct(catalog[0]);
      await cart.clear();
      expect(cart.isEmpty, isTrue);

      final reloaded = CartProvider(cart.repository);
      await reloaded.load(catalog);
      expect(reloaded.isEmpty, isTrue);
    });

    test('cart contents survive a reload from the same store', () async {
      await cart.addProduct(catalog[2], quantity: 2);
      final reloaded = CartProvider(cart.repository);
      await reloaded.load(catalog);
      expect(reloaded.items.length, 1);
      expect(reloaded.items.first.quantity, 2);
      expect(reloaded.items.first.product.id, catalog[2].id);
    });
  });
}
