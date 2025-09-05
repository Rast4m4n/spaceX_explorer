import 'package:spacex_explorer/core/network/api_exception.dart';
import 'package:spacex_explorer/data/api/launchpad/i_launchpad_api.dart';
import 'package:spacex_explorer/data/mappers/launchpad_mapper.dart';
import 'package:spacex_explorer/data/storage/i_data_storage.dart';
import 'package:spacex_explorer/domain/models/launchpad_model.dart';
import 'package:spacex_explorer/domain/repositories/i_launchpad_repository.dart';

/// Реализация репозитория для работы со стартовыми площадками
class LaunchpadRepository implements ILaunchpadRepository {
  LaunchpadRepository({
    required ILaunchpadApi launchpadApi,
    required IDataStorage storage,
  }) : _launchpadApi = launchpadApi,
       _storage = storage;

  final ILaunchpadApi _launchpadApi;

  final IDataStorage _storage;

  @override
  Future<LaunchpadModel> getLaunchpadById(String id) async {
    try {
      // Сначала проверяем кэш
      final cacheKey = 'launchpad_$id';
      final cachedData = await _storage.get(cacheKey);

      if (cachedData != null) {
        return LaunchpadModel(
          id: cachedData['id'] as String,
          name: cachedData['name'] as String,
          locality: cachedData['locality'] as String?,
        );
      }

      // Данных нет в кэше или истекли, получаем из API
      final launchpadDto = await _launchpadApi.getLaunchpadById(id);
      final launchpad = launchpadDto.toModel();

      // Сохраняем в кэш на 4 часа
      await _storage.saveWithTtl(cacheKey, {
        'id': launchpad.id,
        'name': launchpad.name,
        'locality': launchpad.locality,
      });

      return launchpad;
    } on ApiException {
      rethrow;
    } catch (e) {
      throw ApiException(
        type: ApiErrorType.unknown,
        message:
            'Ошибка при получении данных стартовой площадки: ${e.toString()}',
        cause: e,
      );
    }
  }
}
