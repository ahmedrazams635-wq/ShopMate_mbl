import 'package:flutter/foundation.dart';
import '../models/cart_item.dart';
import '../models/product.dart';
import '../services/cart_repository.dart';
import '../utils/cart_math.dart';

/// Owns the live shopping cart, persisting every mutation through
/// [CartRepository].
class CartProvider extends ChangeNotifier {
  final CartRepository repository;
  List<CartItem> _items = [];
  bool _loaded = false;

  CartProvider(this.repository);

  List<CartItem> get items => List.unmodifiable(_items);
  bool get isEmpty => _items.isEmpty;
  bool get loaded => _loaded;

  double get subtotal => CartMath.subtotal(_items);
  double get shipping => CartMath.shipping(_items);
  double get total => CartMath.total(_items);
  int get totalQuantity => CartMath.totalQuantity(_items);
  double get remainingForFreeShipping =>
      CartMath.remainingForFreeShipping(_items);

  Future<void> load(List<Product> catalog) async {
    _items = await repository.load(catalog);
    _loaded = true;
    notifyListeners();
  }

  CartItem? _findMatch(Product product, String? size, String? color) {
    for (final item in _items) {
      if (item.product.id == product.id &&
          item.selectedSize == size &&
          item.selectedColor == color) {
        return item;
      }
    }
    return null;
  }

  Future<void> addProduct(
    Product product, {
    int quantity = 1,
    String? size,
    String? color,
  }) async {
    final existing = _findMatch(product, size, color);
    if (existing != null) {
      existing.quantity += quantity;
    } else {
      _items.add(CartItem(
        product: product,
        quantity: quantity,
        selectedSize: size,
        selectedColor: color,
      ));
    }
    await repository.save(_items);
    notifyListeners();
  }

  Future<void> updateQuantity(CartItem item, int quantity) async {
    if (quantity <= 0) {
      return removeItem(item);
    }
    final index = _items.indexWhere((i) => i.variantKey == item.variantKey);
    if (index == -1) return;
    _items[index].quantity = quantity;
    await repository.save(_items);
    notifyListeners();
  }

  Future<void> removeItem(CartItem item) async {
    _items.removeWhere((i) => i.variantKey == item.variantKey);
    await repository.save(_items);
    notifyListeners();
  }

  Future<void> clear() async {
    _items = [];
    await repository.clear();
    notifyListeners();
  }
}
