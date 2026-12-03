import 'package:flutter/material.dart';
import '../services/settings_repository.dart';

/// Owns the user's light/dark/system theme preference.
class ThemeProvider extends ChangeNotifier {
  final SettingsRepository repository;
  ThemeMode _mode = ThemeMode.system;

  ThemeProvider(this.repository);

  ThemeMode get mode => _mode;

  Future<void> load() async {
    _mode = await repository.loadThemeMode();
    notifyListeners();
  }

  Future<void> setMode(ThemeMode mode) async {
    _mode = mode;
    await repository.saveThemeMode(mode);
    notifyListeners();
  }
}
