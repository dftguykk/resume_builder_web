import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:go_router/go_router.dart';

import '../data/profiles_repository.dart';
import '../viewmodels/profile_view_model.dart';
import '../../github/viewmodels/github_view_model.dart' as ghvm;
import '../../github/data/github_repository.dart';
import '../viewmodels/profiles_list_view_model.dart';

class ResumeView extends StatelessWidget {
  const ResumeView({super.key, required this.id, this.openEditOnStart = false});
  final String id;
  final bool openEditOnStart;

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (context) => ProfileViewModel(context.read<ProfilesRepository>(), id)..load(),
      child: _ResumeBody(openEditOnStart: openEditOnStart),
    );
  }
}

class _ResumeBody extends StatefulWidget {
  const _ResumeBody({required this.openEditOnStart});
  final bool openEditOnStart;

  @override
  State<_ResumeBody> createState() => _ResumeBodyState();
}

class _ResumeBodyState extends State<_ResumeBody> {
  bool _opened = false;

  @override
  Widget build(BuildContext context) {
    final vm = context.watch<ProfileViewModel>();
    final p = vm.profile;
    if (p == null) {
      return const Scaffold(body: Center(child: CircularProgressIndicator()));
    }

    if (widget.openEditOnStart && !_opened) {
      _opened = true;
      WidgetsBinding.instance.addPostFrameCallback((_) => _openEditDialog(context, vm));
    }

    return Scaffold(
      appBar: AppBar(
        title: Text('Резюме: ${p.fullName}'),
        actions: [
          if (p.githubUsername.isNotEmpty)
            IconButton(
              tooltip: 'GitHub статистика',
              icon: const Icon(Icons.bar_chart),
              onPressed: () => context.go('/github/${p.githubUsername}'),
            ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: ListView(
          children: [
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(p.fullName, style: Theme.of(context).textTheme.headlineSmall),
                    const SizedBox(height: 8),
                    Text(p.email),
                    Text(p.phone),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 12),
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Про мене', style: Theme.of(context).textTheme.titleMedium),
                    const SizedBox(height: 8),
                    Text(p.about),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 12),
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Навички', style: Theme.of(context).textTheme.titleMedium),
                    const SizedBox(height: 8),
                    Wrap(
                      spacing: 8,
                      runSpacing: 8,
                      children: [for (final s in p.skills) Chip(label: Text(s))],
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 12),
            if (p.githubUsername.isNotEmpty)
              ChangeNotifierProvider(
                create: (context) => ghvm.GithubViewModel(context.read<GithubRepository>(), p.githubUsername)..load(),
                child: const _GithubInlineCard(),
              ),
            const SizedBox(height: 24),
            FilledButton.tonal(
              onPressed: () => _openEditDialog(context, vm),
              child: const Text('Редагувати дані'),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _openEditDialog(BuildContext context, ProfileViewModel vm) async {
    final p = vm.profile!;
    final formKey = GlobalKey<FormState>();
    final nameCtrl = TextEditingController(text: p.fullName);
    final emailCtrl = TextEditingController(text: p.email);
    final phoneCtrl = TextEditingController(text: p.phone);
    final aboutCtrl = TextEditingController(text: p.about);
    final skillsCtrl = TextEditingController(text: p.skills.join(', '));
    final ghCtrl = TextEditingController(text: p.githubUsername);

    await showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text('Редагувати'),
          content: SingleChildScrollView(
            child: Form(
              key: formKey,
              child: Column(
                children: [
                  TextFormField(
                    controller: nameCtrl,
                    decoration: const InputDecoration(labelText: 'ПІБ'),
                    validator: (v) => (v == null || v.trim().isEmpty) ? 'Обовʼязкове поле' : null,
                  ),
                  TextFormField(controller: emailCtrl, decoration: const InputDecoration(labelText: 'Email')),
                  TextFormField(controller: phoneCtrl, decoration: const InputDecoration(labelText: 'Телефон')),
                  TextFormField(controller: aboutCtrl, decoration: const InputDecoration(labelText: 'Про мене')),
                  TextFormField(controller: skillsCtrl, decoration: const InputDecoration(labelText: 'Навички (через кому)')),
                  TextFormField(controller: ghCtrl, decoration: const InputDecoration(labelText: 'GitHub username')),
                ],
              ),
            ),
          ),
          actions: [
            TextButton(onPressed: () => Navigator.pop(context), child: const Text('Скасувати')),
            FilledButton(
              onPressed: () async {
                if (!formKey.currentState!.validate()) return;
                await vm.update(
                  fullName: nameCtrl.text,
                  email: emailCtrl.text,
                  phone: phoneCtrl.text,
                  about: aboutCtrl.text,
                  skills: skillsCtrl.text.split(',').map((s) => s.trim()).where((s) => s.isNotEmpty).toList(),
                  githubUsername: ghCtrl.text.trim(),
                );
                if (context.mounted) {
                  await context.read<ProfilesListViewModel>().load();
                  Navigator.pop(context);
                }
              },
              child: const Text('Зберегти'),
            ),
          ],
        );
      },
    );
  }
}

class _GithubInlineCard extends StatelessWidget {
  const _GithubInlineCard();

  @override
  Widget build(BuildContext context) {
    final vm = context.watch<ghvm.GithubViewModel>();
    if (vm.loading) {
      return const Card(child: Padding(padding: EdgeInsets.all(16), child: LinearProgressIndicator()));
    }
    if (vm.error != null) {
      return Card(child: Padding(padding: EdgeInsets.all(16), child: Text('GitHub: ${vm.error}')));
    }
    final u = vm.user!;
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          children: [
            CircleAvatar(backgroundImage: NetworkImage(u.avatarUrl)),
            const SizedBox(width: 12),
            Expanded(
              child: Wrap(
                spacing: 12,
                runSpacing: 8,
                children: [
                  Chip(label: Text('Followers: ${u.followers}')),
                  Chip(label: Text('Following: ${u.following}')),
                  Chip(label: Text('Repos: ${u.publicRepos}')),
                  Chip(label: Text('Gists: ${u.publicGists}')),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

