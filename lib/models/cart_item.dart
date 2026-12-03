import 'product.dart';

/// A single line item inside the shopping cart: a product plus the
/// quantity and (optional) size/color the shopper selected.
class CartItem {
  final Product product;
  int quantity;
  final String? selectedSize;
  final String? selectedColor;

  CartItem({
    required this.product,
    this.quantity = 1,
    this.selectedSize,
    this.selectedColor,
  });

  /// A stable key identifying this exact product+variant combination,
  /// so adding the same product with the same options merges quantities
  /// instead of creating a duplicate row.
  String get variantKey =>
      '${product.id}::${selectedSize ?? '-'}::${selectedColor ?? '-'}';

  double get lineTotal => product.price * quantity;

  CartItem copyWith({int? quantity}) => CartItem(
        product: product,
        quantity: quantity ?? this.quantity,
        selectedSize: selectedSize,
        selectedColor: selectedColor,
      );

  Map<String, dynamic> toJson() => {
        'productId': product.id,
        'quantity': quantity,
        'selectedSize': selectedSize,
        'selectedColor': selectedColor,
      };

  static CartItem? fromJson(Map<String, dynamic> json, List<Product> catalog) {
    final product = catalog.where((p) => p.id == json['productId']).toList();
    if (product.isEmpty) return null;
    return CartItem(
      product: product.first,
      quantity: (json['quantity'] as num?)?.toInt() ?? 1,
      selectedSize: json['selectedSize'] as String?,
      selectedColor: json['selectedColor'] as String?,
    );
  }
}
