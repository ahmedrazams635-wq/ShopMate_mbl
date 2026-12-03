import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';

/// Minimal key-value storage contract. Abstracting this behind an
/// interface lets repositories be unit-tested with [InMemoryStore]
/// instead of the real `shared_preferences` plugin, which needs a
/// platform channel that isn't available under plain `flutter test`
/// without mocking.
abstract class KeyValueStore {
  Future<String?> getString(String key);
  Future<void> setString(String key, String value);
  Future<void> remove(String key);
}

/// Real persistence backed by the `shared_preferences` plugin.
class SharedPreferencesStore implements KeyValueStore {
  @override
  Future<String?> getString(String key) async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(key);
  }

  @override
  Future<void> setString(String key, String value) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(key, value);
  }

  @override
  Future<void> remove(String key) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(key);
  }
}

/// A fake, in-memory [KeyValueStore] used by unit tests and (if
/// needed) previews, so persistence logic can be exercised without a
/// platform channel.
class InMemoryStore implements KeyValueStore {
  final Map<String, String> _data = {};

  @override
  Future<String?> getString(String key) async => _data[key];

  @override
  Future<void> setString(String key, String value) async {
    _data[key] = value;
  }

  @override
  Future<void> remove(String key) async {
    _data.remove(key);
  }
}

/// Storage keys used across repositories, centralized to avoid typos.
class StorageKeys {
  static const cart = 'shopmate.cart.v1';
  static const wishlist = 'shopmate.wishlist.v1';
  static const orders = 'shopmate.orders.v1';
  static const themeMode = 'shopmate.settings.themeMode.v1';
}

/// Helpers for encoding/decoding JSON lists through a [KeyValueStore],
/// shared by every repository to avoid repeating try/catch boilerplate.
class JsonListCodec {
  static Future<List<Map<String, dynamic>>> read(
    KeyValueStore store,
    String key,
  ) async {
    final raw = await store.getString(key);
    if (raw == null || raw.isEmpty) return [];
    try {
      final decoded = jsonDecode(raw) as List;
      return decoded.map((e) => Map<String, dynamic>.from(e)).toList();
    } catch (_) {
      // Corrupted or unexpected data — fail safe to an empty list
      // rather than crashing the app on startup.
      return [];
    }
  }

  static Future<void> write(
    KeyValueStore store,
    String key,
    List<Map<String, dynamic>> items,
  ) async {
    await store.setString(key, jsonEncode(items));
  }
}
