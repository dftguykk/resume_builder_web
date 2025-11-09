class GithubUser {
  final String login;
  final String avatarUrl;
  final int followers;
  final int following;
  final int publicRepos;
  final int publicGists;
  final String htmlUrl;

  GithubUser({
    required this.login,
    required this.avatarUrl,
    required this.followers,
    required this.following,
    required this.publicRepos,
    required this.publicGists,
    required this.htmlUrl,
  });

  factory GithubUser.fromJson(Map<String, dynamic> json) => GithubUser(
        login: json['login'] ?? '',
        avatarUrl: json['avatar_url'] ?? '',
        followers: json['followers'] ?? 0,
        following: json['following'] ?? 0,
        publicRepos: json['public_repos'] ?? 0,
        publicGists: json['public_gists'] ?? 0,
        htmlUrl: json['html_url'] ?? '',
      );
}

