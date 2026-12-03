import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:shopmate/main.dart';

void main() {
  testWidgets('ShopMateApp boots to the Home tab without crashing',
      (tester) async {
    // The real SharedPreferencesStore reaches for the shared_preferences
    // plugin, which needs its test-mode mock values seeded before any
    // getInstance() call under flutter_test.
    SharedPreferences.setMockInitialValues({});

    await tester.pumpWidget(const ShopMateApp());
    // First frame renders the splash screen while providers load.
    await tester.pump();
    // Allow the async bootstrap (shared_preferences + provider loads)
    // to complete.
    await tester.pumpAndSettle();

    expect(find.text('ShopMate'), findsOneWidget);
    expect(find.byType(NavigationBar), findsOneWidget);
  });
}
