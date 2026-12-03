import 'package:flutter/material.dart';
import 'storage_service.dart';

/// Persists the user's preferred [ThemeMode].
class SettingsRepository {
  final KeyValueStore store;
  const SettingsRepository(this.store);

  Future<ThemeMode> loadThemeMode() async {
    final raw = await store.getString(StorageKeys.themeMode);
    switch (raw) {
      case 'light':
        return ThemeMode.light;
      case 'dark':
        return ThemeMode.dark;
      default:
        return ThemeMode.system;
    }
  }

  Future<void> saveThemeMode(ThemeMode mode) async {
    await store.setString(StorageKeys.themeMode, mode.name);
  }
}
