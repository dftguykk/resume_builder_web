import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:resume_builder/features/settings/data/theme_repository.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUp(() {
    SharedPreferences.setMockInitialValues({});
  });

  test('default is light when nothing saved', () async {
    final repo = PrefsThemeRepository();
    final mode = await repo.load();
    expect(mode, ThemeMode.light);
  });

  test('save dark then load returns dark', () async {
    final repo = PrefsThemeRepository();
    await repo.save(ThemeMode.dark);
    final mode = await repo.load();
    expect(mode, ThemeMode.dark);
  });
}
