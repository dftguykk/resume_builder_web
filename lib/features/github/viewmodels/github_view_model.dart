import 'package:flutter/foundation.dart';
import '../data/github_repository.dart';
import '../models/github_user.dart';

class GithubViewModel extends ChangeNotifier {
  GithubViewModel(this._repo, this.username);

  final GithubRepository _repo;
  final String username;

  bool _loading = true;
  String? _error;
  GithubUser? _user;

  bool get loading => _loading;
  String? get error => _error;
  GithubUser? get user => _user;

  Future<void> load() async {
    _loading = true;
    _error = null;
    notifyListeners();
    try {
      _user = await _repo.getUser(username);
    } catch (e) {
      _error = e.toString();
    } finally {
      _loading = false;
      notifyListeners();
    }
  }
}

