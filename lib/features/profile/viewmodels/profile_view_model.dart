import 'package:flutter/foundation.dart';
import '../data/profiles_repository.dart';
import '../models/profile.dart';

class ProfileViewModel extends ChangeNotifier {
  ProfileViewModel(this._repo, this._id);
  final ProfilesRepository _repo;
  final String _id;

  Profile? _profile;
  Profile? get profile => _profile;

  void load() {
    _profile = _repo.getById(_id);
    notifyListeners();
  }

  Future<void> update({
    String? fullName,
    String? email,
    String? phone,
    String? about,
    List<String>? skills,
    String? githubUsername,
  }) async {
    if (_profile == null) return;
    _profile = _profile!.copyWith(
      fullName: fullName,
      email: email,
      phone: phone,
      about: about,
      skills: skills,
      githubUsername: githubUsername,
    );
    await _repo.upsert(_profile!);
    notifyListeners();
  }
}

