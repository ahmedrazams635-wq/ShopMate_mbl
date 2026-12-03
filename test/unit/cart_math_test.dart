import 'package:flutter_test/flutter_test.dart';
import 'package:shopmate/data/sample_products.dart';
import 'package:shopmate/models/cart_item.dart';
import 'package:shopmate/utils/cart_math.dart';

void main() {
  final productA = sampleProducts[0]; // 89.99
  final productB = sampleProducts[1]; // 64.50

  group('CartMath', () {
    test('subtotal is zero for an empty cart', () {
      expect(CartMath.subtotal([]), 0.0);
    });

    test('subtotal sums line totals across items and quantities', () {
      final items = [
        CartItem(product: productA, quantity: 2), // 179.98
        CartItem(product: productB, quantity: 1), // 64.50
      ];
      expect(CartMath.subtotal(items), closeTo(244.48, 0.001));
    });

    test('totalQuantity sums quantities, not line count', () {
      final items = [
        CartItem(product: productA, quantity: 3),
        CartItem(product: productB, quantity: 2),
      ];
      expect(CartMath.totalQuantity(items), 5);
    });

    test('shipping is free at/above the threshold', () {
      final items = [CartItem(product: productA, quantity: 1)]; // 89.99
      expect(CartMath.shipping(items), 0.0);
    });

    test('shipping is flat-rate below the threshold', () {
      final items = [CartItem(product: productB, quantity: 1)]; // 64.50
      expect(CartMath.shipping(items), CartMath.flatShippingRate);
    });

    test('shipping is zero for an empty cart', () {
      expect(CartMath.shipping([]), 0.0);
    });

    test('total is subtotal plus shipping', () {
      final items = [CartItem(product: productB, quantity: 1)];
      expect(
        CartMath.total(items),
        closeTo(CartMath.subtotal(items) + CartMath.shipping(items), 0.001),
      );
    });

    test('remainingForFreeShipping is zero once threshold is met', () {
      final items = [CartItem(product: productA, quantity: 1)];
      expect(CartMath.remainingForFreeShipping(items), 0.0);
    });

    test('remainingForFreeShipping reports the exact gap', () {
      final items = [CartItem(product: productB, quantity: 1)]; // 64.50
      final expectedGap = CartMath.freeShippingThreshold - 64.50;
      expect(
        CartMath.remainingForFreeShipping(items),
        closeTo(expectedGap, 0.001),
      );
    });

    test('variantKey distinguishes same product with different options', () {
      final a = CartItem(product: productA, selectedSize: '8');
      final b = CartItem(product: productA, selectedSize: '9');
      expect(a.variantKey == b.variantKey, isFalse);
    });

    test('variantKey matches for identical product+variant combos', () {
      final a = CartItem(product: productA, selectedSize: '8', selectedColor: 'Black');
      final b = CartItem(product: productA, selectedSize: '8', selectedColor: 'Black');
      expect(a.variantKey, b.variantKey);
    });
  });
}
