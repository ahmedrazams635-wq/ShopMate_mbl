import 'package:flutter_test/flutter_test.dart';
import 'package:shopmate/models/address.dart';

void main() {
  group('ShippingValidators.validateName', () {
    test('rejects null and empty', () {
      expect(ShippingValidators.validateName(null), isNotNull);
      expect(ShippingValidators.validateName(''), isNotNull);
    });
    test('rejects a single character', () {
      expect(ShippingValidators.validateName('A'), isNotNull);
    });
    test('accepts a normal name', () {
      expect(ShippingValidators.validateName('Jamie Rivera'), isNull);
    });
  });

  group('ShippingValidators.validateEmail', () {
    test('rejects missing @', () {
      expect(ShippingValidators.validateEmail('not-an-email'), isNotNull);
    });
    test('rejects missing domain suffix', () {
      expect(ShippingValidators.validateEmail('a@b'), isNotNull);
    });
    test('accepts a well-formed address', () {
      expect(ShippingValidators.validateEmail('jamie.rivera@example.com'), isNull);
    });
  });

  group('ShippingValidators.validatePhone', () {
    test('rejects too few digits', () {
      expect(ShippingValidators.validatePhone('12345'), isNotNull);
    });
    test('accepts a formatted phone number', () {
      expect(ShippingValidators.validatePhone('+1 (555) 123-4567'), isNull);
    });
  });

  group('ShippingValidators.validateAddress', () {
    test('rejects a too-short address', () {
      expect(ShippingValidators.validateAddress('12 A'), isNotNull);
    });
    test('accepts a full street address', () {
      expect(ShippingValidators.validateAddress('123 Maple Street'), isNull);
    });
  });

  group('ShippingValidators.validateCity', () {
    test('rejects empty', () {
      expect(ShippingValidators.validateCity(''), isNotNull);
    });
    test('accepts a city name', () {
      expect(ShippingValidators.validateCity('Springfield'), isNull);
    });
  });

  group('ShippingValidators.validatePostalCode', () {
    test('rejects too-short codes', () {
      expect(ShippingValidators.validatePostalCode('1'), isNotNull);
    });
    test('accepts a valid postal code', () {
      expect(ShippingValidators.validatePostalCode('94103'), isNull);
    });
  });
}
