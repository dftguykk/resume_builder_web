import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../viewmodels/github_view_model.dart';

class GithubStatsView extends StatelessWidget {
  const GithubStatsView({super.key, required this.username});

  final String username;

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (context) => GithubViewModel(context.read(), username)..load(),
      child: const _GithubBody(),
    );
  }
}

class _GithubBody extends StatelessWidget {
  const _GithubBody();

  @override
  Widget build(BuildContext context) {
    final vm = context.watch<GithubViewModel>();

    return Scaffold(
      appBar: AppBar(title: const Text('GitHub статистика')),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 600),
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Builder(
              builder: (_) {
                if (vm.loading) return const CircularProgressIndicator();
                if (vm.error != null) return Text('Помилка: ${vm.error}');
                final u = vm.user!;
                return Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Row(
                      children: [
                        CircleAvatar(radius: 32, backgroundImage: NetworkImage(u.avatarUrl)),
                        const SizedBox(width: 16),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(u.login, style: Theme.of(context).textTheme.titleLarge),
                              Text(u.htmlUrl, style: Theme.of(context).textTheme.bodySmall),
                            ],
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),
                    Wrap(
                      spacing: 12,
                      runSpacing: 12,
                      children: [
                        _stat('Followers', u.followers),
                        _stat('Following', u.following),
                        _stat('Repos', u.publicRepos),
                        _stat('Gists', u.publicGists),
                      ],
                    ),
                  ],
                );
              },
            ),
          ),
        ),
      ),
    );
  }

  Widget _stat(String title, int value) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(title),
            const SizedBox(height: 8),
            Text('$value', style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
          ],
        ),
      ),
    );
  }
}

