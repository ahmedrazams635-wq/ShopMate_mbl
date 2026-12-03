import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shopmate/widgets/quantity_selector.dart';

void main() {
  testWidgets('tapping + calls onChanged with quantity + 1', (tester) async {
    int? newValue;
    await tester.pumpWidget(MaterialApp(
      home: Scaffold(
        body: QuantitySelector(
          quantity: 2,
          onChanged: (q) => newValue = q,
        ),
      ),
    ));

    await tester.tap(find.byIcon(Icons.add));
    expect(newValue, 3);
  });

  testWidgets('tapping - calls onChanged with quantity - 1', (tester) async {
    int? newValue;
    await tester.pumpWidget(MaterialApp(
      home: Scaffold(
        body: QuantitySelector(
          quantity: 2,
          onChanged: (q) => newValue = q,
        ),
      ),
    ));

    await tester.tap(find.byIcon(Icons.remove));
    expect(newValue, 1);
  });

  testWidgets('- button is disabled at the minimum quantity', (tester) async {
    bool called = false;
    await tester.pumpWidget(MaterialApp(
      home: Scaffold(
        body: QuantitySelector(
          quantity: 1,
          min: 1,
          onChanged: (_) => called = true,
        ),
      ),
    ));

    final button = tester.widget<IconButton>(
      find.ancestor(
        of: find.byIcon(Icons.remove),
        matching: find.byType(IconButton),
      ),
    );
    expect(button.onPressed, isNull);

    await tester.tap(find.byIcon(Icons.remove));
    expect(called, isFalse);
  });
}
