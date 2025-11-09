import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:resume_builder/features/profile/data/profiles_repository.dart';
import 'package:resume_builder/features/profile/models/profile.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUp(() {
    SharedPreferences.setMockInitialValues({});
  });

  test('init seeds data when storage empty', () async {
    final repo = InMemoryProfilesRepository();
    await repo.init();
    expect(repo.getAll().isNotEmpty, true);
  });

  test('upsert persists and can be reloaded', () async {
    final r1 = InMemoryProfilesRepository();
    await r1.init();

    final p = Profile(
      id: 't1',
      fullName: 'Test User',
      email: 't@e.com',
      phone: '',
      about: 'about',
      skills: const ['Dart'],
      githubUsername: '',
    );
    await r1.upsert(p);

    final r2 = InMemoryProfilesRepository();
    await r2.init();
    expect(r2.getById('t1')?.fullName, 'Test User');
  });
}
