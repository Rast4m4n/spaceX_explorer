/// Модель стартовой площадки
class LaunchpadModel {
  /// Уникальный идентификатор стартовой площадки
  final String id;

  /// Название стартовой площадки
  final String name;

  /// Местоположение стартовой площадки
  final String? locality;

  /// Создает экземпляр Launchpad
  LaunchpadModel({required this.id, required this.name, this.locality});
}
