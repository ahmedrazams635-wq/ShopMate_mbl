import '../models/cart_item.dart';
import '../models/product.dart';
import 'storage_service.dart';

/// Persists the shopping cart as a list of {productId, quantity,
/// selectedSize, selectedColor} entries.
class CartRepository {
  final KeyValueStore store;
  const CartRepository(this.store);

  Future<List<CartItem>> load(List<Product> catalog) async {
    final raw = await JsonListCodec.read(store, StorageKeys.cart);
    final items = <CartItem>[];
    for (final json in raw) {
      final item = CartItem.fromJson(json, catalog);
      if (item != null) items.add(item);
    }
    return items;
  }

  Future<void> save(List<CartItem> items) async {
    await JsonListCodec.write(
      store,
      StorageKeys.cart,
      items.map((i) => i.toJson()).toList(),
    );
  }

  Future<void> clear() => store.remove(StorageKeys.cart);
}
