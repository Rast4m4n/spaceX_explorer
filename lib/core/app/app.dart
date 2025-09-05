import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:spacex_explorer/core/di/i_di_scope.dart';
import 'package:spacex_explorer/features/list_rocket_launchers/list_launchers_screen.dart';
import 'package:spacex_explorer/features/list_rocket_launchers/list_launchers_vm.dart';
import 'package:spacex_explorer/features/details_launchers/details_launchers_vm.dart';

/// Главное приложение SpaceX Explorer
class App extends StatelessWidget {
  final IDiScope diScope;

  const App({super.key, required this.diScope});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        // Провайдер для контейнера зависимостей
        ChangeNotifierProvider<IDiScope>.value(value: diScope),

        // Провайдер для ViewModel списка запусков
        ChangeNotifierProxyProvider<IDiScope, ListLaunchersViewModel>(
          create:
              (context) => ListLaunchersViewModel(
                launchRepository: diScope.launchRepository,
              ),
          update:
              (context, diScope, previous) =>
                  previous ??
                  ListLaunchersViewModel(
                    launchRepository: diScope.launchRepository,
                  ),
        ),

        // Провайдер для ViewModel деталей запуска
        ChangeNotifierProxyProvider<IDiScope, DetailsLaunchersViewModel>(
          create:
              (context) => DetailsLaunchersViewModel(
                launchRepository: diScope.launchRepository,
                rocketRepository: diScope.rocketRepository,
                launchpadRepository: diScope.launchpadRepository,
              ),
          update:
              (context, diScope, previous) =>
                  previous ??
                  DetailsLaunchersViewModel(
                    launchRepository: diScope.launchRepository,
                    rocketRepository: diScope.rocketRepository,
                    launchpadRepository: diScope.launchpadRepository,
                  ),
        ),
      ],
      child: SafeArea(
        child: MaterialApp(
          title: 'SpaceX Explorer',
          theme: ThemeData(useMaterial3: true),
          home: const ListLaunchersScreen(),
          debugShowCheckedModeBanner: false,
        ),
      ),
    );
  }
}
