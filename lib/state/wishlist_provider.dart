import 'package:flutter/foundation.dart';
import '../services/wishlist_repository.dart';

/// Owns the set of wishlisted product IDs, persisting through
/// [WishlistRepository].
class WishlistProvider extends ChangeNotifier {
  final WishlistRepository repository;
  Set<String> _productIds = {};

  WishlistProvider(this.repository);

  Set<String> get productIds => Set.unmodifiable(_productIds);

  bool contains(String productId) => _productIds.contains(productId);

  Future<void> load() async {
    _productIds = await repository.load();
    notifyListeners();
  }

  Future<void> toggle(String productId) async {
    if (_productIds.contains(productId)) {
      _productIds.remove(productId);
    } else {
      _productIds.add(productId);
    }
    await repository.save(_productIds);
    notifyListeners();
  }

  Future<void> remove(String productId) async {
    _productIds.remove(productId);
    await repository.save(_productIds);
    notifyListeners();
  }
}
