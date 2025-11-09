import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'router/app_router.dart';

import 'features/profile/data/profiles_repository.dart';
import 'features/profile/viewmodels/profiles_list_view_model.dart';
import 'features/github/services/github_service.dart';
import 'features/github/data/github_repository.dart';

import 'features/settings/data/theme_repository.dart';
import 'features/settings/viewmodels/theme_view_model.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        Provider<ThemeRepository>(create: (_) => PrefsThemeRepository()),
        ChangeNotifierProvider(create: (c) => ThemeViewModel(c.read())..load()),

        Provider<ProfilesRepository>(create: (_) => InMemoryProfilesRepository()),
        ChangeNotifierProvider(create: (c) => ProfilesListViewModel(c.read())..load()),
        Provider(create: (_) => GithubService()),
        Provider(create: (c) => GithubRepository(c.read())),
      ],
      child: Builder(builder: (context) {
        final theme = context.watch<ThemeViewModel>();
        return MaterialApp.router(
          debugShowCheckedModeBanner: false,
          title: 'ЛР: Резюме-білдер',
          theme: ThemeData(
            brightness: Brightness.light,
            colorSchemeSeed: Colors.teal,
            useMaterial3: true,
          ),
          darkTheme: ThemeData(
            brightness: Brightness.dark,
            colorSchemeSeed: Colors.teal,
            useMaterial3: true,
          ),
          themeMode: theme.mode,
          routerConfig: AppRouter.create(),
        );
      }),
    );
  }
}

