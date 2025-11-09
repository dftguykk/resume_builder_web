import '../models/github_user.dart';
import '../services/github_service.dart';

class GithubRepository {
  GithubRepository(this._service);
  final GithubService _service;

  final Map<String, GithubUser> _cache = {};

  Future<GithubUser> getUser(String username) async {
    if (_cache.containsKey(username)) return _cache[username]!;
    final user = await _service.fetchUser(username);
    _cache[username] = user;
    return user;
  }
}

