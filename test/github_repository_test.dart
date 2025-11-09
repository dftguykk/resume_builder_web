import 'package:flutter_test/flutter_test.dart';

import 'package:resume_builder/features/github/data/github_repository.dart';
import 'package:resume_builder/features/github/models/github_user.dart';
import 'package:resume_builder/features/github/services/github_service.dart';

// Фейковий сервіс без HTTP
class _FakeGithubService implements GithubService {
  @override
  Future<GithubUser> fetchUser(String username) async {
    return GithubUser(
      login: username,
      avatarUrl: 'http://x',
      followers: 1,
      following: 2,
      publicRepos: 3,
      publicGists: 4,
      htmlUrl: 'http://gh/$username',
    );
  }
}

void main() {
  test('repository caches by username', () async {
    final repo = GithubRepository(_FakeGithubService());

    final u1 = await repo.getUser('alice');
    final u2 = await repo.getUser('alice');

    expect(identical(u1, u2), true);
    expect(u1.login, 'alice');
  });
}
