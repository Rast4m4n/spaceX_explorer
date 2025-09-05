import 'package:spacex_explorer/domain/models/launchpad_model.dart';

/// Интерфейс репозитория для поставки данных о стартовых площадках
abstract class ILaunchpadRepository {
  /// Получить данные стартовой площадки по ID
  ///
  /// [id] - уникальный идентификатор стартовой площадки
  ///
  /// Возвращает данные стартовой площадки или выбрасывает исключение
  Future<LaunchpadModel> getLaunchpadById(String id);
}
