import 'package:shared_preferences/shared_preferences.dart';
import 'package:flutter/material.dart';

abstract class ThemeRepository {
  Future<ThemeMode> load();
  Future<void> save(ThemeMode mode);
}

class PrefsThemeRepository implements ThemeRepository {
  static const _key = 'app_theme_mode_v1';

  @override
  Future<ThemeMode> load() async {
    final prefs = await SharedPreferences.getInstance();
    final v = prefs.getString(_key);
    switch (v) {
      case 'dark':
        return ThemeMode.dark;
      case 'light':
        return ThemeMode.light;
      default:
        return ThemeMode.light;
    }
  }

  @override
  Future<void> save(ThemeMode mode) async {
    final prefs = await SharedPreferences.getInstance();
    final v = switch (mode) {
      ThemeMode.dark => 'dark',
      ThemeMode.light => 'light',
      _ => 'light',
    };
    await prefs.setString(_key, v);
  }
}

