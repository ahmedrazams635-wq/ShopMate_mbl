import 'dart:convert';
import 'storage_service.dart';

/// Persists the wishlist as a plain list of product IDs.
class WishlistRepository {
  final KeyValueStore store;
  const WishlistRepository(this.store);

  Future<Set<String>> load() async {
    final raw = await store.getString(StorageKeys.wishlist);
    if (raw == null || raw.isEmpty) return {};
    try {
      final decoded = jsonDecode(raw) as List;
      return decoded.map((e) => e.toString()).toSet();
    } catch (_) {
      return {};
    }
  }

  Future<void> save(Set<String> productIds) async {
    await store.setString(StorageKeys.wishlist, jsonEncode(productIds.toList()));
  }
}
