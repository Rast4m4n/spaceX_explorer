import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:spacex_explorer/features/details_launchers/details_launchers_vm.dart';
import 'package:spacex_explorer/features/widgets/universal_image.dart';

/// Экран деталей запуска ракеты
class DetailsLaunchersScreen extends StatefulWidget {
  const DetailsLaunchersScreen({super.key, required this.launchId});

  final String launchId;

  @override
  State<DetailsLaunchersScreen> createState() => _DetailsLaunchersScreenState();
}

class _DetailsLaunchersScreenState extends State<DetailsLaunchersScreen> {
  @override
  void initState() {
    super.initState();
    // Загружаем детали запуска при инициализации экрана
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<DetailsLaunchersViewModel>().loadLaunchDetails(
        widget.launchId,
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Детали запуска'),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      body: Consumer<DetailsLaunchersViewModel>(
        builder: (context, viewModel, child) {
          if (viewModel.isLoading) {
            return const Center(child: CircularProgressIndicator());
          }

          // обработчик ошибок при загрузке данных
          if (viewModel.hasError) {
            return Center(
              child: Column(
                spacing: 8,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.error_outline,
                    size: 64,
                    color: Theme.of(context).colorScheme.error,
                  ),
                  Text(
                    'Ошибка загрузки',
                    style: Theme.of(context).textTheme.headlineSmall,
                  ),
                  Text(
                    viewModel.errorMessage ?? 'Неизвестная ошибка',
                    textAlign: TextAlign.center,
                    style: Theme.of(context).textTheme.bodyMedium,
                  ),
                  ElevatedButton(
                    onPressed: viewModel.retry,
                    child: const Text('Повторить'),
                  ),
                ],
              ),
            );
          }

          if (viewModel.launch == null) {
            return const Center(child: Text('Данные запуска не найдены'));
          }

          return SingleChildScrollView(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              spacing: 16,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Основная информация о запуске
                _LaunchInfoCard(launch: viewModel.launch!),

                // Информация о ракете
                if (viewModel.rocket != null)
                  _RocketInfoCard(rocket: viewModel.rocket!),

                // Информация о стартовой площадке
                if (viewModel.launchpad != null)
                  _LaunchpadInfoCard(launchpad: viewModel.launchpad!),
              ],
            ),
          );
        },
      ),
    );
  }
}

/// Карточка с основной информацией о запуске
class _LaunchInfoCard extends StatelessWidget {
  final dynamic launch;
  const _LaunchInfoCard({required this.launch});

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Логотип миссии
            if (launch.smallImageUrl != null) ...[
              Center(
                child: UniversalImage(
                  imageUrl: launch.smallImageUrl,
                  size: 160,
                ),
              ),
              const SizedBox(height: 16),
            ],

            // Название миссии
            Text(
              launch.missionName,
              style: Theme.of(
                context,
              ).textTheme.headlineMedium?.copyWith(fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 8),

            // Дата и время запуска
            Row(
              children: [
                const Icon(Icons.schedule, size: 20),
                const SizedBox(width: 8),
                Text(
                  'Дата: ${_formatDateTime(launch.dateUtc)}',
                  style: Theme.of(context).textTheme.bodyLarge,
                ),
              ],
            ),

            const SizedBox(height: 16),

            // Описание миссии
            if (launch.details != null && launch.details.isNotEmpty) ...[
              Text(
                'Описание:',
                style: Theme.of(
                  context,
                ).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 8),
              Text(
                launch.details,
                style: Theme.of(context).textTheme.bodyMedium,
              ),
            ],
          ],
        ),
      ),
    );
  }

  /// Форматирует дату и время для отображения
  String _formatDateTime(DateTime date) {
    return '${date.day.toString().padLeft(2, '0')}.${date.month.toString().padLeft(2, '0')}.${date.year} ${date.hour.toString().padLeft(2, '0')}:${date.minute.toString().padLeft(2, '0')} UTC';
  }
}

/// Карточка с информацией о ракете
class _RocketInfoCard extends StatelessWidget {
  const _RocketInfoCard({required this.rocket});
  final dynamic rocket;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                const Icon(Icons.rocket, size: 24),
                const SizedBox(width: 8),
                Text(
                  'Ракета',
                  style: Theme.of(
                    context,
                  ).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold),
                ),
              ],
            ),

            const SizedBox(height: 12),

            Text(rocket.name, style: Theme.of(context).textTheme.titleMedium),

            if (rocket.description != null &&
                rocket.description.isNotEmpty) ...[
              const SizedBox(height: 8),
              Text(
                rocket.description,
                style: Theme.of(context).textTheme.bodyMedium,
              ),
            ],
          ],
        ),
      ),
    );
  }
}

/// Карточка с информацией о стартовой площадке
class _LaunchpadInfoCard extends StatelessWidget {
  const _LaunchpadInfoCard({required this.launchpad});
  final dynamic launchpad;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                const Icon(Icons.location_on, size: 24),
                const SizedBox(width: 8),
                Text(
                  'Стартовая площадка',
                  style: Theme.of(
                    context,
                  ).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold),
                ),
              ],
            ),

            const SizedBox(height: 12),

            Text(
              launchpad.name,
              style: Theme.of(context).textTheme.titleMedium,
            ),

            if (launchpad.locality != null &&
                launchpad.locality.isNotEmpty) ...[
              const SizedBox(height: 8),
              Text(
                launchpad.locality,
                style: Theme.of(context).textTheme.bodyMedium,
              ),
            ],
          ],
        ),
      ),
    );
  }
}
