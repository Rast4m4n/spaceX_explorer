import 'package:hive_flutter/hive_flutter.dart';
import 'package:spacex_explorer/data/storage/i_data_storage.dart';

/// Реализация локального хранилища на основе Hive
class HiveStorage implements IDataStorage {
  static const String _boxName = 'spacex_cache';
  static const String _ttlKey = '_ttl_';

  late Box<Map> _box;

  @override
  Future<void> init() async {
    await Hive.initFlutter();
    _box = await Hive.openBox<Map>(_boxName);
  }

  @override
  Future<void> saveWithTtl(
    String key,
    Map<String, dynamic> data, {
    int ttlHours = 4,
  }) async {
    // Добавляем метку времени истечения срока действия
    final dataWithTtl = Map<String, dynamic>.from(data);
    dataWithTtl[_ttlKey] =
        DateTime.now().add(Duration(hours: ttlHours)).millisecondsSinceEpoch;

    await _box.put(key, dataWithTtl);
  }

  @override
  Future<Map<String, dynamic>?> get(String key) async {
    final data = _box.get(key);
    if (data == null) return null;

    // Проверяем срок действия
    final ttl = data[_ttlKey] as int?;
    if (ttl != null) {
      final expirationTime = DateTime.fromMillisecondsSinceEpoch(ttl);
      if (DateTime.now().isAfter(expirationTime)) {
        // Срок действия истек, удаляем данные
        await delete(key);
        return null;
      }
    }

    // Удаляем TTL из возвращаемых данных
    final result = Map<String, dynamic>.from(data);
    result.remove(_ttlKey);
    return result;
  }

  @override
  Future<void> delete(String key) async {
    await _box.delete(key);
  }

  @override
  Future<void> clear() async {
    await _box.clear();
  }
}
