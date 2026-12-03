import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shopmate/widgets/empty_state.dart';

void main() {
  testWidgets('EmptyState shows title, message, and optional action', (tester) async {
    bool actionPressed = false;

    await tester.pumpWidget(MaterialApp(
      home: Scaffold(
        body: EmptyState(
          icon: Icons.shopping_cart_outlined,
          title: 'Your cart is empty',
          message: 'Browse the catalog and add something you love.',
          actionLabel: 'Shop now',
          onAction: () => actionPressed = true,
        ),
      ),
    ));

    expect(find.text('Your cart is empty'), findsOneWidget);
    expect(find.text('Browse the catalog and add something you love.'),
        findsOneWidget);
    expect(find.text('Shop now'), findsOneWidget);

    await tester.tap(find.text('Shop now'));
    expect(actionPressed, isTrue);
  });

  testWidgets('EmptyState hides the action button when none is given', (tester) async {
    await tester.pumpWidget(const MaterialApp(
      home: Scaffold(
        body: EmptyState(
          icon: Icons.favorite_border,
          title: 'Your wishlist is empty',
          message: 'Tap the heart on any product to save it for later.',
        ),
      ),
    ));

    expect(find.byType(FilledButton), findsNothing);
  });
}
