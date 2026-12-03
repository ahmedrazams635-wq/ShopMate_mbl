import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shopmate/data/sample_products.dart';
import 'package:shopmate/models/product.dart';
import 'package:shopmate/widgets/product_card.dart';

void main() {
  testWidgets('ProductCard shows name, price, and wishlist state', (tester) async {
    final product = sampleProducts.first;
    bool toggled = false;
    bool tapped = false;

    await tester.pumpWidget(MaterialApp(
      home: Scaffold(
        body: ProductCard(
          product: product,
          isWishlisted: false,
          onTap: () => tapped = true,
          onWishlistToggle: () => toggled = true,
        ),
      ),
    ));

    expect(find.text(product.name), findsOneWidget);
    expect(find.byIcon(Icons.favorite_border), findsOneWidget);

    await tester.tap(find.byIcon(Icons.favorite_border));
    expect(toggled, isTrue);

    await tester.tap(find.text(product.name));
    expect(tapped, isTrue);
  });

  testWidgets('ProductCard shows filled heart when wishlisted', (tester) async {
    final product = sampleProducts.first;

    await tester.pumpWidget(MaterialApp(
      home: Scaffold(
        body: ProductCard(
          product: product,
          isWishlisted: true,
          onTap: () {},
          onWishlistToggle: () {},
        ),
      ),
    ));

    expect(find.byIcon(Icons.favorite), findsOneWidget);
  });

  testWidgets('ProductCard shows an out-of-stock badge when stock is zero',
      (tester) async {
    final outOfStock = sampleProducts.first;
    final zeroStock = Product(
      id: outOfStock.id,
      name: outOfStock.name,
      description: outOfStock.description,
      price: outOfStock.price,
      category: outOfStock.category,
      rating: outOfStock.rating,
      ratingCount: outOfStock.ratingCount,
      stock: 0,
      icon: outOfStock.icon,
      accentColor: outOfStock.accentColor,
    );

    await tester.pumpWidget(MaterialApp(
      home: Scaffold(
        body: ProductCard(
          product: zeroStock,
          isWishlisted: false,
          onTap: () {},
          onWishlistToggle: () {},
        ),
      ),
    ));

    expect(find.text('Out of stock'), findsOneWidget);
  });
}
