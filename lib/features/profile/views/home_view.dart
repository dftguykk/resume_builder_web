import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

import '../viewmodels/profiles_list_view_model.dart';
import '../../settings/viewmodels/theme_view_model.dart';

class HomeView extends StatelessWidget {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    final vm = context.watch<ProfilesListViewModel>();
    final items = vm.items;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Варіанти резюме'),
        actions: [
          Builder(
            builder: (context) {
              final isDark = Theme.of(context).brightness == Brightness.dark;
              return IconButton(
                tooltip: isDark ? 'Світла тема' : 'Темна тема',
                icon: Icon(isDark ? Icons.light_mode : Icons.dark_mode),
                onPressed: () => context.read<ThemeViewModel>().toggle(),
              );
            },
          ),
        ],
      ),
      body: ListView.separated(
        padding: const EdgeInsets.all(12),
        itemCount: items.length,
        separatorBuilder: (_, __) => const SizedBox(height: 8),
        itemBuilder: (context, index) {
          final p = items[index];
          return Card(
            child: ListTile(
              title: Text(p.fullName),
              subtitle: Text(p.about, maxLines: 2, overflow: TextOverflow.ellipsis),
              trailing: PopupMenuButton<String>(
                onSelected: (v) async {
                  if (v == 'duplicate') {
                    final newId = await context.read<ProfilesListViewModel>().duplicateFrom(p.id);
                    if (context.mounted) context.go('/resume/$newId', extra: true);
                  }
                },
                itemBuilder: (_) => const [
                  PopupMenuItem(value: 'duplicate', child: Text('Дублювати')),
                ],
              ),
              onTap: () => context.go('/resume/${p.id}'),
            ),
          );
        },
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () async {
          final newId = await context.read<ProfilesListViewModel>().createBlank();
          if (context.mounted) context.go('/resume/$newId', extra: true);
        },
        icon: const Icon(Icons.add),
        label: const Text('Створити'),
      ),
    );
  }
}

