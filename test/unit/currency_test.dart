import 'package:flutter_test/flutter_test.dart';
import 'package:shopmate/utils/currency.dart';

void main() {
  group('formatCurrency', () {
    test('formats a simple amount with two decimals', () {
      expect(formatCurrency(9.5), r'$9.50');
    });

    test('rounds to the nearest cent', () {
      expect(formatCurrency(9.996), r'$10.00');
    });

    test('inserts thousands separators', () {
      expect(formatCurrency(1234.5), r'$1,234.50');
    });

    test('handles zero', () {
      expect(formatCurrency(0), r'$0.00');
    });

    test('handles large amounts with multiple separators', () {
      expect(formatCurrency(1234567.89), r'$1,234,567.89');
    });
  });
}
