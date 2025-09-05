import 'package:spacex_explorer/data/dto/rocket_dto.dart';
import 'package:spacex_explorer/domain/models/rocket_model.dart';

/// Расширение для преобразования RocketDto в модель Rocket
extension RocketDtoMapper on RocketDto {
  /// Преобразует DTO ракеты в модель
  ///
  /// Выполняет простое маппинг полей без дополнительной обработки
  RocketModel toModel() {
    return RocketModel(id: id, name: name, description: description);
  }
}
