import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/profile.dart';

abstract class ProfilesRepository {
  Future<void> init();
  List<Profile> getAll();
  Profile? getById(String id);
  Future<void> upsert(Profile p);
  Future<String> createBlank();
  Future<String> duplicateFrom(String sourceId);
}

class InMemoryProfilesRepository implements ProfilesRepository {
  static const _storageKey = 'profiles_repo_items_v1';
  final List<Profile> _items = [];
  bool _loaded = false;

  String _newId() => DateTime.now().millisecondsSinceEpoch.toString();

  @override
  Future<void> init() async {
    if (_loaded) return;
    final prefs = await SharedPreferences.getInstance();
    final jsonStr = prefs.getString(_storageKey);
    if (jsonStr != null) {
      final list = jsonDecode(jsonStr) as List;
      _items..clear()..addAll(list.map((e) => Profile.fromJson(e as Map<String, dynamic>)));
    } else {
      _seed();
      await _persist();
    }
    _loaded = true;
  }

  void _seed() {
    _items.addAll(const [
      Profile(
        id: 'std',
        fullName: 'Онищенко Данило',
        email: 'onyschenkodanylo@gmail.com',
        phone: '+380 00 000 00 00',
        about: 'Студент ХПІ. Цікавлюсь Flutter.',
        skills: ['Dart', 'Flutter', 'REST', 'Git'],
        githubUsername: 'dftguykk',
      ),
      Profile(
        id: 'mobile',
        fullName: 'Онищенко Данило',
        email: 'onyschenkodanylo@gmail.com',
        phone: '+380 00 000 00 00',
        about: 'Фокус на Mobile, знання Flutter, CI/CD.',
        skills: ['Flutter', 'Dart', 'Firebase', 'CI/CD'],
        githubUsername: 'dftguykk',
      ),
      Profile(
        id: 'gamedev',
        fullName: 'Онищенко Данило',
        email: 'onyschenkodanylo@gmail.com',
        phone: '+380 00 000 00 00',
        about: 'Інтерес розробки ігор на Unreal Engine 5.',
        skills: ['C++', 'Blueprints'],
        githubUsername: 'dftguykk',
      ),
    ]);
  }

  Future<void> _persist() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_storageKey, jsonEncode(_items.map((e) => e.toJson()).toList()));
  }

  @override
  List<Profile> getAll() => List.unmodifiable(_items);

  @override
  Profile? getById(String id) =>
      _items.cast<Profile?>().firstWhere((p) => p!.id == id, orElse: () => null);

  @override
  Future<void> upsert(Profile p) async {
    final idx = _items.indexWhere((e) => e.id == p.id);
    if (idx == -1) _items.add(p); else _items[idx] = p;
    await _persist();
  }

  @override
  Future<String> createBlank() async {
    final id = _newId();
    final p = Profile(
      id: id,
      fullName: 'Нове резюме',
      email: '',
      phone: '',
      about: '',
      skills: const [],
      githubUsername: '',
    );
    await upsert(p);
    return id;
  }

  @override
  Future<String> duplicateFrom(String sourceId) async {
    final src = getById(sourceId);
    if (src == null) throw Exception('Не знайдено резюме: $sourceId');
    final id = _newId();
    final copy = src.copyWith(id: id, fullName: '${src.fullName} (копія)');
    await upsert(copy);
    return id;
  }
}

