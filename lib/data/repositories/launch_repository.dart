import 'package:spacex_explorer/core/network/api_exception.dart';
import 'package:spacex_explorer/data/api/launchers/i_launchers_api.dart';
import 'package:spacex_explorer/data/mappers/launch_mapper.dart';
import 'package:spacex_explorer/data/storage/i_data_storage.dart';
import 'package:spacex_explorer/domain/models/launch_model.dart';
import 'package:spacex_explorer/domain/repositories/i_launch_repository.dart';

/// Реализация репозитория для работы с запусками ракет
class LaunchRepository implements ILaunchRepository {
  LaunchRepository({
    required ILaunchersApi launchersApi,
    required IDataStorage storage,
  }) : _launchersApi = launchersApi,
       _storage = storage;

  final ILaunchersApi _launchersApi;

  final IDataStorage _storage;

  @override
  Future<List<LaunchModel>> getLaunches({
    required int page,
    required int pageSize,
  }) async {
    try {
      // Получаем все запуски из API (SpaceX API не поддерживает пагинацию)
      final launchesDto = await _launchersApi.getLaunches();

      // Применяем пагинацию на стороне клиента
      final startIndex = page * pageSize;
      final endIndex = (startIndex + pageSize).clamp(0, launchesDto.length);

      if (startIndex >= launchesDto.length) {
        return [];
      }

      final paginatedLaunches = launchesDto.sublist(startIndex, endIndex);

      // Преобразуем DTO в модели
      return paginatedLaunches.map((dto) => dto.toModel()).toList();
    } on ApiException {
      rethrow;
    } catch (e) {
      throw ApiException(
        type: ApiErrorType.unknown,
        message: 'Ошибка при получении списка запусков: ${e.toString()}',
        cause: e,
      );
    }
  }

  @override
  Future<LaunchModel> getLaunchById(String id) async {
    try {
      // Сначала проверяем кэш
      final cacheKey = 'launch_$id';
      final cachedData = await _storage.get(cacheKey);

      if (cachedData != null) {
        return LaunchModel(
          id: cachedData['id'] as String,
          missionName: cachedData['missionName'] as String,
          dateUtc: DateTime.parse(cachedData['dateUtc'] as String),
          smallImageUrl: cachedData['smallImageUrl'] as String?,
          rocketId: cachedData['rocketId'] as String?,
          launchpadId: cachedData['launchpadId'] as String?,
          details: cachedData['details'] as String?,
        );
      }

      // Данных нет в кэше или истекли, получаем из API
      final launchDto = await _launchersApi.getLaunchById(id);
      final launch = launchDto.toModel();

      // Сохраняем в кэш на 4 часа
      await _storage.saveWithTtl(cacheKey, {
        'id': launch.id,
        'missionName': launch.missionName,
        'dateUtc': launch.dateUtc.toIso8601String(),
        'smallImageUrl': launch.smallImageUrl,
        'rocketId': launch.rocketId,
        'launchpadId': launch.launchpadId,
        'details': launch.details,
      });

      return launch;
    } on ApiException {
      rethrow;
    } catch (e) {
      throw ApiException(
        type: ApiErrorType.unknown,
        message: 'Ошибка при получении деталей запуска: ${e.toString()}',
        cause: e,
      );
    }
  }
}
