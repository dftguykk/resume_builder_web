import 'package:flutter/material.dart';
import '../data/theme_repository.dart';

class ThemeViewModel extends ChangeNotifier {
  ThemeViewModel(this._repo);
  final ThemeRepository _repo;

  ThemeMode _mode = ThemeMode.light;
  ThemeMode get mode => _mode;

  Future<void> load() async {
    _mode = await _repo.load();
    notifyListeners();
  }

  Future<void> set(ThemeMode m) async {
    _mode = m;
    notifyListeners();
    await _repo.save(m);
  }

  Future<void> toggle() async {
    await set(_mode == ThemeMode.light ? ThemeMode.dark : ThemeMode.light);
  }
}

