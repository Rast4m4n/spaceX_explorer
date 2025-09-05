import 'package:spacex_explorer/data/dto/launchpad_dto.dart';
import 'package:spacex_explorer/domain/models/launchpad_model.dart';

/// Расширение для преобразования LaunchpadDto в модель Launchpad
extension LaunchpadDtoMapper on LaunchpadDto {
  /// Преобразует DTO стартовой площадки в модель
  ///
  /// Выполняет простое маппинг полей без дополнительной обработки
  LaunchpadModel toModel() {
    return LaunchpadModel(id: id, name: name, locality: locality);
  }
}
