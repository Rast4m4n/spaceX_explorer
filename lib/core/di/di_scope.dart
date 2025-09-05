import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:spacex_explorer/core/di/i_di_scope.dart';
import 'package:spacex_explorer/data/api/launchers/i_launchers_api.dart';
import 'package:spacex_explorer/data/api/launchers/launchers_api.dart';
import 'package:spacex_explorer/data/api/rockets/i_rocket_api.dart';
import 'package:spacex_explorer/data/api/rockets/rocket_api.dart';
import 'package:spacex_explorer/data/api/launchpad/i_launchpad_api.dart';
import 'package:spacex_explorer/data/api/launchpad/launchpad_api.dart';
import 'package:spacex_explorer/data/repositories/launch_repository.dart';
import 'package:spacex_explorer/data/repositories/rocket_repository.dart';
import 'package:spacex_explorer/data/repositories/launchpad_repository.dart';
import 'package:spacex_explorer/data/storage/i_data_storage.dart';
import 'package:spacex_explorer/data/storage/hive_storage.dart';
import 'package:spacex_explorer/domain/repositories/i_launch_repository.dart';
import 'package:spacex_explorer/domain/repositories/i_rocket_repository.dart';
import 'package:spacex_explorer/domain/repositories/i_launchpad_repository.dart';

/// Реализация контейнера зависимостей
class DiScope with ChangeNotifier implements IDiScope {
  late final http.Client _httpClient;
  late final IDataStorage _storage;
  late final ILaunchersApi _launchersApi;
  late final IRocketApi _rocketApi;
  late final ILaunchpadApi _launchpadApi;
  late final ILaunchRepository _launchRepository;
  late final IRocketRepository _rocketRepository;
  late final ILaunchpadRepository _launchpadRepository;

  @override
  Future<void> init() async {
    _httpClient = http.Client();

    _storage = HiveStorage();
    await _storage.init();

    _launchersApi = LaunchersApi(client: _httpClient);
    _rocketApi = RocketApi(client: _httpClient);
    _launchpadApi = LaunchpadApi(client: _httpClient);

    _launchRepository = LaunchRepository(
      launchersApi: _launchersApi,
      storage: _storage,
    );
    _rocketRepository = RocketRepository(
      rocketApi: _rocketApi,
      storage: _storage,
    );
    _launchpadRepository = LaunchpadRepository(
      launchpadApi: _launchpadApi,
      storage: _storage,
    );
  }

  @override
  http.Client get httpClient => _httpClient;

  @override
  IDataStorage get storage => _storage;

  @override
  ILaunchersApi get launchersApi => _launchersApi;

  @override
  IRocketApi get rocketApi => _rocketApi;

  @override
  ILaunchpadApi get launchpadApi => _launchpadApi;

  @override
  ILaunchRepository get launchRepository => _launchRepository;

  @override
  IRocketRepository get rocketRepository => _rocketRepository;

  @override
  ILaunchpadRepository get launchpadRepository => _launchpadRepository;
}
