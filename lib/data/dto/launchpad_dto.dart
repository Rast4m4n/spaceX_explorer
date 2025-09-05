/// DTO для данных стартовой площадки из SpaceX API
class LaunchpadDto {
  /// Уникальный идентификатор стартовой площадки
  final String id;

  /// Название стартовой площадки
  final String name;

  /// Местоположение стартовой площадки
  final String? locality;

  /// Создает экземпляр LaunchpadDto
  LaunchpadDto({required this.id, required this.name, this.locality});

  /// Создает LaunchpadDto из JSON ответа SpaceX API
  ///
  /// [json] - JSON объект с данными стартовой площадки
  factory LaunchpadDto.fromJson(Map<String, dynamic> json) {
    return LaunchpadDto(
      id: json['id'] as String,
      name: json['name'] as String? ?? '',
      locality: json['locality'] as String?,
    );
  }
}
