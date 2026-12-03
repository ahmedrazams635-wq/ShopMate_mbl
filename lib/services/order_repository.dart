import '../models/order.dart';
import 'storage_service.dart';

/// Persists placed orders, newest first.
class OrderRepository {
  final KeyValueStore store;
  const OrderRepository(this.store);

  Future<List<Order>> load() async {
    final raw = await JsonListCodec.read(store, StorageKeys.orders);
    return raw.map(Order.fromJson).toList();
  }

  Future<void> save(List<Order> orders) async {
    await JsonListCodec.write(
      store,
      StorageKeys.orders,
      orders.map((o) => o.toJson()).toList(),
    );
  }
}
