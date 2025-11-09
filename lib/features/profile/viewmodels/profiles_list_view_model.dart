import 'package:flutter/foundation.dart';
import '../data/profiles_repository.dart';
import '../models/profile.dart';

class ProfilesListViewModel extends ChangeNotifier {
  ProfilesListViewModel(this._repo);
  final ProfilesRepository _repo;

  List<Profile> _items = const [];
  List<Profile> get items => _items;

  Future<void> load() async {
    await _repo.init();
    _items = _repo.getAll();
    notifyListeners();
  }

  Future<String> createBlank() async {
    final id = await _repo.createBlank();
    await load();
    return id;
  }

  Future<String> duplicateFrom(String sourceId) async {
    final id = await _repo.duplicateFrom(sourceId);
    await load();
    return id;
  }
}

