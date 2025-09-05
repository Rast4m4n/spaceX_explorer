import 'package:spacex_explorer/data/dto/launch_dto.dart';

/// Интерфейс API для работы с запусками ракет SpaceX
abstract class ILaunchersApi {
  /// Получить список всех запусков
  ///
  /// Возвращает список DTO запусков или выбрасывает исключение
  Future<List<LaunchDto>> getLaunches();

  /// Получить данные конкретного запуска по ID
  ///
  /// [id] - уникальный идентификатор запуска
  ///
  /// Возвращает DTO запуска или выбрасывает исключение
  Future<LaunchDto> getLaunchById(String id);
}
