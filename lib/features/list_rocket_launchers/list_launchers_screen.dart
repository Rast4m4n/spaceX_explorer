import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:spacex_explorer/features/list_rocket_launchers/list_launchers_vm.dart';
import 'package:spacex_explorer/features/details_launchers/details_launchers_screen.dart';
import 'package:spacex_explorer/features/widgets/universal_image.dart';

/// Экран списка запусков ракет
class ListLaunchersScreen extends StatefulWidget {
  const ListLaunchersScreen({super.key});

  @override
  State<ListLaunchersScreen> createState() => _ListLaunchersScreenState();
}

class _ListLaunchersScreenState extends State<ListLaunchersScreen> {
  final TextEditingController _searchController = TextEditingController();

  @override
  void initState() {
    super.initState();
    // Загружаем данные при инициализации экрана
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<ListLaunchersViewModel>().loadLaunches();
    });
  }

  @override
  void dispose() {
    // Диспоузим поисковый контроллер, чтобы не нагружать память
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('SpaceX Explorer'),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      body: Column(
        children: [
          // Поисковая строка
          _SearchTextField(searchController: _searchController),
          // Список запусков
          Expanded(
            child: Consumer<ListLaunchersViewModel>(
              builder: (context, viewModel, child) {
                if (viewModel.isLoading && viewModel.launches.isEmpty) {
                  return const Center(child: CircularProgressIndicator());
                }

                if (viewModel.hasError) {
                  return Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          Icons.error_outline,
                          size: 64,
                          color: Theme.of(context).colorScheme.error,
                        ),
                        const SizedBox(height: 16),
                        Text(
                          'Ошибка загрузки',
                          style: Theme.of(context).textTheme.headlineSmall,
                        ),
                        const SizedBox(height: 8),
                        Text(
                          viewModel.errorMessage ?? 'Неизвестная ошибка',
                          textAlign: TextAlign.center,
                          style: Theme.of(context).textTheme.bodyMedium,
                        ),
                        const SizedBox(height: 16),
                        ElevatedButton(
                          onPressed: viewModel.retry,
                          child: const Text('Повторить'),
                        ),
                      ],
                    ),
                  );
                }

                if (viewModel.launches.isEmpty) {
                  return const Center(child: Text('Запуски не найдены'));
                }

                return ListView.builder(
                  itemCount:
                      viewModel.launches.length +
                      (viewModel.hasMoreData ? 1 : 0),
                  itemBuilder: (context, index) {
                    if (index == viewModel.launches.length) {
                      // Кнопка загрузки следующей страницы
                      return Padding(
                        padding: const EdgeInsets.all(16.0),
                        child: Center(
                          child:
                              viewModel.isLoading
                                  ? const CircularProgressIndicator()
                                  : ElevatedButton(
                                    onPressed: viewModel.loadMoreLaunches,
                                    child: const Text('Загрузить еще'),
                                  ),
                        ),
                      );
                    }

                    final launch = viewModel.launches[index];
                    return _LaunchCard(launch: launch);
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

class _SearchTextField extends StatelessWidget {
  const _SearchTextField({required TextEditingController searchController})
    : _searchController = searchController;

  final TextEditingController _searchController;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: TextField(
        controller: _searchController,
        decoration: InputDecoration(
          hintText: 'Поиск по названию миссии...',
          prefixIcon: const Icon(Icons.search),
          suffixIcon: IconButton(
            icon: const Icon(Icons.clear),
            onPressed: () {
              _searchController.clear();
              context.read<ListLaunchersViewModel>().clearSearch();
            },
          ),
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
        ),
        onChanged: (query) {
          context.read<ListLaunchersViewModel>().searchLaunches(query);
        },
      ),
    );
  }
}

/// Виджет карточки запуска
class _LaunchCard extends StatelessWidget {
  /// Данные запуска для отображения
  final dynamic launch;

  const _LaunchCard({required this.launch});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: ListTile(
        leading:
            launch.smallImageUrl != null
                ? UniversalImage(imageUrl: launch.smallImageUrl)
                : const CircleAvatar(child: Icon(Icons.rocket_launch)),
        title: Text(
          launch.missionName,
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        subtitle: Text(
          'Дата: ${_formatDate(launch.dateUtc)}',
          style: Theme.of(context).textTheme.bodySmall,
        ),
        trailing: const Icon(Icons.arrow_forward_ios),
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => DetailsLaunchersScreen(launchId: launch.id),
            ),
          );
        },
      ),
    );
  }

  /// Форматирует дату для отображения
  String _formatDate(DateTime date) {
    return '${date.day.toString().padLeft(2, '0')}.${date.month.toString().padLeft(2, '0')}.${date.year}';
  }
}
