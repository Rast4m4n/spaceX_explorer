import 'package:spacex_explorer/core/network/api_exception.dart';
import 'package:spacex_explorer/data/api/rockets/i_rocket_api.dart';
import 'package:spacex_explorer/data/mappers/rocket_mapper.dart';
import 'package:spacex_explorer/data/storage/i_data_storage.dart';
import 'package:spacex_explorer/domain/models/rocket_model.dart';
import 'package:spacex_explorer/domain/repositories/i_rocket_repository.dart';

/// Реализация репозитория для работы с ракетами
class RocketRepository implements IRocketRepository {
  RocketRepository({
    required IRocketApi rocketApi,
    required IDataStorage storage,
  }) : _rocketApi = rocketApi,
       _storage = storage;

  final IRocketApi _rocketApi;
  final IDataStorage _storage;

  @override
  Future<RocketModel> getRocketById(String id) async {
    try {
      // Сначала проверяем кэш
      final cacheKey = 'rocket_$id';
      final cachedData = await _storage.get(cacheKey);

      if (cachedData != null) {
        return RocketModel(
          id: cachedData['id'] as String,
          name: cachedData['name'] as String,
          description: cachedData['description'] as String?,
        );
      }

      // Данных нет в кэше или истекли, получаем из API
      final rocketDto = await _rocketApi.getRocketById(id);
      final rocket = rocketDto.toModel();

      // Сохраняем в кэш на 4 часа
      await _storage.saveWithTtl(cacheKey, {
        'id': rocket.id,
        'name': rocket.name,
        'description': rocket.description,
      });

      return rocket;
    } on ApiException {
      rethrow;
    } catch (e) {
      throw ApiException(
        type: ApiErrorType.unknown,
        message: 'Ошибка при получении данных ракеты: ${e.toString()}',
        cause: e,
      );
    }
  }
}
