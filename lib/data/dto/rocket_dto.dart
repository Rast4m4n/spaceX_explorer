/// DTO для данных ракеты из SpaceX API
class RocketDto {
  /// Уникальный идентификатор ракеты
  final String id;

  /// Название ракеты
  final String name;

  /// Описание ракеты
  final String? description;

  /// Создает экземпляр RocketDto
  RocketDto({required this.id, required this.name, this.description});

  /// Создает RocketDto из JSON ответа SpaceX API
  ///
  /// [json] - JSON объект с данными ракеты
  factory RocketDto.fromJson(Map<String, dynamic> json) {
    return RocketDto(
      id: json['id'] as String,
      name: json['name'] as String? ?? '',
      description: json['description'] as String?,
    );
  }
}
