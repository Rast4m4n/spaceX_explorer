import 'package:spacex_explorer/data/dto/rocket_dto.dart';

/// Интерфейс API для работы с ракетами SpaceX
abstract class IRocketApi {
  /// Получить данные ракеты по ID
  ///
  /// [id] - уникальный идентификатор ракеты
  ///
  /// Возвращает DTO ракеты или выбрасывает исключение
  Future<RocketDto> getRocketById(String id);
}
