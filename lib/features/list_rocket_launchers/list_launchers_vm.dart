import 'package:flutter/material.dart';
import 'package:spacex_explorer/core/network/api_exception.dart';
import 'package:spacex_explorer/domain/models/launch_model.dart';
import 'package:spacex_explorer/domain/repositories/i_launch_repository.dart';

/// ViewModel для экрана списка запусков ракет
class ListLaunchersViewModel extends ChangeNotifier {
  ListLaunchersViewModel({required ILaunchRepository launchRepository})
    : _launchRepository = launchRepository;

  final ILaunchRepository _launchRepository;

  /// Список всех загруженных запусков
  List<LaunchModel> _allLaunches = [];

  /// Отфильтрованный список запусков для отображения
  List<LaunchModel> _filteredLaunches = [];

  /// Текущий поисковый запрос
  String _searchQuery = '';

  /// Размер страницы для пагинации
  final int _pageSize = 20;

  /// Текущая страница
  int _currentPage = 0;

  /// Флаг загрузки данных
  bool _isLoading = false;

  /// Флаг ошибки
  bool _hasError = false;

  /// Сообщение об ошибке
  String? _errorMessage;

  /// Геттеры для доступа к состоянию
  List<LaunchModel> get launches => _filteredLaunches;
  bool get isLoading => _isLoading;
  bool get hasError => _hasError;
  String? get errorMessage => _errorMessage;
  String get searchQuery => _searchQuery;
  bool get hasMoreData => _currentPage * _pageSize < _allLaunches.length;

  /// Загружает первую страницу запусков
  Future<void> loadLaunches() async {
    if (_isLoading) return;

    _setLoading(true);
    _clearError();

    try {
      final launches = await _launchRepository.getLaunches(
        page: 0,
        pageSize: _pageSize,
      );

      _allLaunches = launches;
      _currentPage = 0;
      _applySearch();
      notifyListeners();
    } on ApiException catch (e) {
      _setError('Ошибка загрузки: ${e.message}');
    } catch (e) {
      _setError('Неизвестная ошибка: ${e.toString()}');
    } finally {
      _setLoading(false);
    }
  }

  /// Загружает следующую страницу запусков
  Future<void> loadMoreLaunches() async {
    if (_isLoading || !hasMoreData) return;

    _setLoading(true);

    try {
      final nextPage = _currentPage + 1;
      final launches = await _launchRepository.getLaunches(
        page: nextPage,
        pageSize: _pageSize,
      );

      _allLaunches.addAll(launches);
      _currentPage = nextPage;
      _applySearch();
      notifyListeners();
    } on ApiException catch (e) {
      _setError('Ошибка загрузки: ${e.message}');
    } catch (e) {
      _setError('Неизвестная ошибка: ${e.toString()}');
    } finally {
      _setLoading(false);
    }
  }

  /// Выполняет поиск по названию миссии
  ///
  /// [query] - поисковый запрос
  void searchLaunches(String query) {
    _searchQuery = query.toLowerCase();
    _applySearch();
    notifyListeners();
  }

  /// Очищает поисковый запрос
  void clearSearch() {
    searchLaunches('');
  }

  /// Применяет поисковый фильтр к списку запусков
  void _applySearch() {
    if (_searchQuery.isEmpty) {
      _filteredLaunches = List.from(_allLaunches);
    } else {
      _filteredLaunches =
          _allLaunches
              .where(
                (launch) =>
                    launch.missionName.toLowerCase().contains(_searchQuery),
              )
              .toList();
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
    await loadLaunches();
  }
}
