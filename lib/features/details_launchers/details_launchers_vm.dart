import 'package:flutter/material.dart';
import 'package:spacex_explorer/core/network/api_exception.dart';
import 'package:spacex_explorer/domain/models/launch_model.dart';
import 'package:spacex_explorer/domain/models/rocket_model.dart';
import 'package:spacex_explorer/domain/models/launchpad_model.dart';
import 'package:spacex_explorer/domain/repositories/i_launch_repository.dart';
import 'package:spacex_explorer/domain/repositories/i_rocket_repository.dart';
import 'package:spacex_explorer/domain/repositories/i_launchpad_repository.dart';

/// ViewModel для экрана деталей запуска
class DetailsLaunchersViewModel extends ChangeNotifier {
  DetailsLaunchersViewModel({
    required ILaunchRepository launchRepository,
    required IRocketRepository rocketRepository,
    required ILaunchpadRepository launchpadRepository,
  }) : _launchRepository = launchRepository,
       _rocketRepository = rocketRepository,
       _launchpadRepository = launchpadRepository;

  final ILaunchRepository _launchRepository;

  final IRocketRepository _rocketRepository;

  final ILaunchpadRepository _launchpadRepository;

  LaunchModel? _launch;

  RocketModel? _rocket;

  LaunchpadModel? _launchpad;

  /// Флаг загрузки данных
  bool _isLoading = false;

  /// Флаг ошибки
  bool _hasError = false;

  /// Сообщение об ошибке
  String? _errorMessage;

  /// Геттеры для доступа к состоянию
  LaunchModel? get launch => _launch;
  RocketModel? get rocket => _rocket;
  LaunchpadModel? get launchpad => _launchpad;
  bool get isLoading => _isLoading;
  bool get hasError => _hasError;
  String? get errorMessage => _errorMessage;

  /// Загружает детали запуска по ID
  ///
  /// [launchId] - ID запуска
  Future<void> loadLaunchDetails(String launchId) async {
    if (_isLoading) return;

    _setLoading(true);
    _clearError();

    try {
      // Загружаем данные запуска
      _launch = await _launchRepository.getLaunchById(launchId);

      // Загружаем данные ракеты, если ID указан
      if (_launch?.rocketId != null) {
        try {
          _rocket = await _rocketRepository.getRocketById(_launch!.rocketId!);
        } catch (e) {
          // Игнорируем ошибки загрузки ракеты, чтобы не блокировать отображение запуска
          debugPrint('Ошибка загрузки ракеты: $e');
        }
      }

      // Загружаем данные стартовой площадки, если ID указан
      if (_launch?.launchpadId != null) {
        try {
          _launchpad = await _launchpadRepository.getLaunchpadById(
            _launch!.launchpadId!,
          );
        } catch (e) {
          // Игнорируем ошибки загрузки стартовой площадки
          debugPrint('Ошибка загрузки стартовой площадки: $e');
        }
      }

      notifyListeners();
    } on ApiException catch (e) {
      _setError('Ошибка загрузки: ${e.message}');
    } catch (e) {
      _setError('Неизвестная ошибка: ${e.toString()}');
    } finally {
      _setLoading(false);
    }
  }

  /// Устанавливает состояние загрузки
  void _setLoading(bool loading) {
    _isLoading = loading;
    notifyListeners();
  }

  /// Устанавливает ошибку
  void _setError(String message) {
    _hasError = true;
    _errorMessage = message;
    notifyListeners();
  }

  /// Очищает ошибку
  void _clearError() {
    _hasError = false;
    _errorMessage = null;
  }

  /// Повторяет загрузку данных при ошибке
  Future<void> retry() async {
    if (_launch?.id != null) {
      await loadLaunchDetails(_launch!.id);
    }
  }
}
