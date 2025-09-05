/// Модель ракеты
class RocketModel {
  /// Уникальный идентификатор ракеты
  final String id;

  /// Название ракеты
  final String name;

  /// Описание ракеты
  final String? description;

  /// Создает экземпляр Rocket
  RocketModel({required this.id, required this.name, this.description});
}
