/// Formats a double as a USD-style currency string without depending
/// on the `intl` package (kept out of pubspec.yaml to minimize deps).
String formatCurrency(double amount) {
  final rounded = (amount * 100).round() / 100;
  final isNegative = rounded < 0;
  final absValue = rounded.abs();
  final fixed = absValue.toStringAsFixed(2);
  final parts = fixed.split('.');
  final wholePart = parts[0];
  final decimalPart = parts[1];

  final buffer = StringBuffer();
  for (int i = 0; i < wholePart.length; i++) {
    final remaining = wholePart.length - i;
    if (i != 0 && remaining % 3 == 0) buffer.write(',');
    buffer.write(wholePart[i]);
  }

  return '${isNegative ? '-' : ''}\$$buffer.$decimalPart';
}
