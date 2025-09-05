import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:spacex_explorer/data/api/launchers/i_launchers_api.dart';
import 'package:spacex_explorer/data/api/rockets/i_rocket_api.dart';
import 'package:spacex_explorer/data/api/launchpad/i_launchpad_api.dart';
import 'package:spacex_explorer/data/storage/i_data_storage.dart';
import 'package:spacex_explorer/domain/repositories/i_launch_repository.dart';
import 'package:spacex_explorer/domain/repositories/i_rocket_repository.dart';
import 'package:spacex_explorer/domain/repositories/i_launchpad_repository.dart';

/// Интерфейс контейнера зависимостей
abstract class IDiScope with ChangeNotifier {
  /// Инициализация контейнера зависимостей
  Future<void> init();

  /// HTTP клиент для выполнения запросов
  http.Client get httpClient;

  /// Локальное хранилище данных
  IDataStorage get storage;

  /// API для работы с инфой о запусках ракеты
  ILaunchersApi get launchersApi;

  /// API для работы с с инфой о ракетах
  IRocketApi get rocketApi;

  /// API для работы со инфой о стартовых площадках
  ILaunchpadApi get launchpadApi;

  /// Репозиторий для поставки данных о запусках ракет
  ILaunchRepository get launchRepository;

  /// Репозиторий для поставки данных о ракетах
  IRocketRepository get rocketRepository;

  /// Репозиторий для поставки данных о стартовых площадках
  ILaunchpadRepository get launchpadRepository;
}
