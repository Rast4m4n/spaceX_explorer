import 'package:spacex_explorer/data/dto/launch_dto.dart';
import 'package:spacex_explorer/domain/models/launch_model.dart';

/// Расширение для преобразования LaunchDto в  модель Launch
extension LaunchDtoMapper on LaunchDto {
  /// Преобразует DTO запуска в модель
  ///
  /// Выполняет маппинг полей и парсинг даты из строки UTC
  LaunchModel toModel() {
    return LaunchModel(
      id: id,
      missionName: name,
      dateUtc:
          DateTime.tryParse(dateUtc) ??
          DateTime.fromMillisecondsSinceEpoch(0, isUtc: true),
      smallImageUrl: smallImageUrl,
      rocketId: rocket,
      launchpadId: launchpad,
      details: details,
    );
  }
}
