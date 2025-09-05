import 'package:spacex_explorer/domain/models/launch_model.dart';

/// Интерфейс репозитория для поставки данных о запусках ракет
abstract class ILaunchRepository {
  /// Получить список запусков с пагинацией
  ///
  /// [page] - номер страницы (начиная с 0)
  /// [pageSize] - размер страницы
  ///
  /// Возвращает список запусков или выбрасывает исключение
  Future<List<LaunchModel>> getLaunches({
    required int page,
    required int pageSize,
  });

  /// Получить детали запуска по ID
  ///
  /// [id] - уникальный идентификатор запуска
  ///
  /// Возвращает данные запуска или выбрасывает исключение
  Future<LaunchModel> getLaunchById(String id);
}
