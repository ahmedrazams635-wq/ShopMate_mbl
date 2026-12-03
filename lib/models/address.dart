/// Shipping / contact details collected at checkout.
class ShippingDetails {
  final String fullName;
  final String email;
  final String phone;
  final String addressLine;
  final String city;
  final String postalCode;

  const ShippingDetails({
    required this.fullName,
    required this.email,
    required this.phone,
    required this.addressLine,
    required this.city,
    required this.postalCode,
  });

  Map<String, dynamic> toJson() => {
        'fullName': fullName,
        'email': email,
        'phone': phone,
        'addressLine': addressLine,
        'city': city,
        'postalCode': postalCode,
      };

  static ShippingDetails fromJson(Map<String, dynamic> json) =>
      ShippingDetails(
        fullName: json['fullName'] as String? ?? '',
        email: json['email'] as String? ?? '',
        phone: json['phone'] as String? ?? '',
        addressLine: json['addressLine'] as String? ?? '',
        city: json['city'] as String? ?? '',
        postalCode: json['postalCode'] as String? ?? '',
      );
}

/// Validates shipping/contact form fields. Pure functions so they're
/// trivially unit-testable without a widget tree.
class ShippingValidators {
  static String? validateName(String? value) {
    if (value == null || value.trim().length < 2) {
      return 'Enter your full name';
    }
    return null;
  }

  static String? validateEmail(String? value) {
    if (value == null || value.trim().isEmpty) return 'Enter an email address';
    final pattern = RegExp(r'^[\w\.\-+]+@[\w\-]+\.[a-zA-Z]{2,}$');
    if (!pattern.hasMatch(value.trim())) return 'Enter a valid email address';
    return null;
  }

  static String? validatePhone(String? value) {
    if (value == null || value.trim().isEmpty) return 'Enter a phone number';
    final digitsOnly = value.replaceAll(RegExp(r'[^0-9]'), '');
    if (digitsOnly.length < 7) return 'Enter a valid phone number';
    return null;
  }

  static String? validateAddress(String? value) {
    if (value == null || value.trim().length < 5) {
      return 'Enter a complete street address';
    }
    return null;
  }

  static String? validateCity(String? value) {
    if (value == null || value.trim().isEmpty) return 'Enter a city';
    return null;
  }

  static String? validatePostalCode(String? value) {
    if (value == null || value.trim().length < 3) {
      return 'Enter a valid postal code';
    }
    return null;
  }
}
