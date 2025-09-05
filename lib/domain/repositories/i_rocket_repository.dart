import 'package:spacex_explorer/domain/models/rocket_model.dart';

/// Интерфейс репозитория для поставки данных о ракетамх
abstract class IRocketRepository {
  /// Получить данные ракеты по ID
  ///
  /// [id] - уникальный идентификатор ракеты
  ///
  /// Возвращает данные ракеты или выбрасывает исключение
  Future<RocketModel> getRocketById(String id);
}
