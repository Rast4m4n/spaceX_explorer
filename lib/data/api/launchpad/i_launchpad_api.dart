import 'package:spacex_explorer/data/dto/launchpad_dto.dart';

/// Интерфейс API для работы со стартовыми площадками SpaceX
abstract class ILaunchpadApi {
  /// Получить данные стартовой площадки по ID
  ///
  /// [id] - уникальный идентификатор стартовой площадки
  ///
  /// Возвращает DTO стартовой площадки или выбрасывает исключение
  Future<LaunchpadDto> getLaunchpadById(String id);
}
