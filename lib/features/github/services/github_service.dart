import 'dart:convert';
import 'package:http/http.dart' as http;

import '../models/github_user.dart';

class GithubService {
  static const _base = 'https://api.github.com/users';

  Future<GithubUser> fetchUser(String username) async {
    final uri = Uri.parse('$_base/$username');
    final res = await http.get(uri, headers: {
      'Accept': 'application/vnd.github+json',
      'X-GitHub-Api-Version': '2022-11-28',
    });
    if (res.statusCode != 200) {
      throw Exception('GitHub error: ${res.statusCode} ${res.reasonPhrase}');
    }
    final map = jsonDecode(res.body) as Map<String, dynamic>;
    return GithubUser.fromJson(map);
  }
}

