/// Модель запуска ракеты
class LaunchModel {
  /// Уникальный идентификатор запуска
  final String id;

  /// Название миссии
  final String missionName;

  /// Дата и время запуска в UTC
  final DateTime dateUtc;

  /// URL маленького изображения (логотип миссии)
  final String? smallImageUrl;

  /// ID ракеты
  final String? rocketId;

  /// ID стартовой площадки
  final String? launchpadId;

  /// Детальное описание миссии
  final String? details;

  /// Создает экземпляр Launch
  LaunchModel({
    required this.id,
    required this.missionName,
    required this.dateUtc,
    this.smallImageUrl,
    this.rocketId,
    this.launchpadId,
    this.details,
  });

  /// Форматирует дату для отображения
  String formatDate() {
    return '${dateUtc.day.toString().padLeft(2, '0')}.${dateUtc.month.toString().padLeft(2, '0')}.${dateUtc.year}';
  }

  /// Форматирует дату и время для отображения
  String formatDateTime() {
    return '${dateUtc.day.toString().padLeft(2, '0')}.${dateUtc.month.toString().padLeft(2, '0')}.${dateUtc.year} ${dateUtc.hour.toString().padLeft(2, '0')}:${dateUtc.minute.toString().padLeft(2, '0')} UTC';
  }
}
