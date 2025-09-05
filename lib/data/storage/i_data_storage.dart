/// Интерфейс для локального хранения данных
abstract class IDataStorage {
  /// Инициализация хранилища
  Future<void> init();

  /// Сохранить данные с TTL (Time To Live)
  ///
  /// [key] - ключ для сохранения
  ///
  /// [data] - данные для сохранения
  ///
  /// [ttlHours] - время жизни в часах (по умолчанию 4 часа)
  Future<void> saveWithTtl(
    String key,
    Map<String, dynamic> data, {
    int ttlHours = 4,
  });

  /// Получить данные по ключу
  ///
  /// [key] - ключ для поиска
  ///
  /// Возвращает данные или null если не найдены или истек срок действия
  Future<Map<String, dynamic>?> get(String key);

  /// Удалить данные по ключу
  ///
  /// [key] - ключ для удаления
  Future<void> delete(String key);

  /// Очистить все данные
  Future<void> clear();
}
