/// DTO для данных о запусках ракеты из SpaceX API
class LaunchDto {
  /// Уникальный идентификатор запуска
  final String id;

  /// Название миссии
  final String name;

  /// Дата запуска в UTC формате
  final String dateUtc;

  /// URL маленького изображения
  final String? smallImageUrl;

  /// ID ракеты
  final String? rocket;

  /// ID стартовой площадки
  final String? launchpad;

  /// Детальное описание миссии
  final String? details;

  /// Создает экземпляр LaunchDto
  LaunchDto({
    required this.id,
    required this.name,
    required this.dateUtc,
    this.smallImageUrl,
    this.rocket,
    this.launchpad,
    this.details,
  });

  /// Создает LaunchDto из JSON ответа SpaceX API
  ///
  /// [json] - JSON объект с данными запуска
  factory LaunchDto.fromJson(Map<String, dynamic> json) {
    // Извлекаем URL маленького изображения из вложенной структуры links -> patch ->small
    String? smallImg;
    final links = json['links'] as Map<String, dynamic>?;
    if (links != null) {
      final patch = links['patch'] as Map<String, dynamic>?;
      if (patch != null) {
        smallImg = patch['small'] as String?;
        // Проверяем, что URL не пустой и валидный
        if (smallImg != null && smallImg.isEmpty) {
          smallImg = null;
        }
      }
    }

    return LaunchDto(
      id: json['id'] as String,
      name: json['name'] as String? ?? '',
      dateUtc: json['date_utc'] as String? ?? '',
      smallImageUrl: smallImg,
      rocket: json['rocket'] as String?,
      launchpad: json['launchpad'] as String?,
      details: json['details'] as String?,
    );
  }
}
