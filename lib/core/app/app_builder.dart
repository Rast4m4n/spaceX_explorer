import 'package:flutter/material.dart';
import 'package:spacex_explorer/core/app/app.dart';
import 'package:spacex_explorer/core/di/di_scope.dart';
import 'package:spacex_explorer/core/di/i_di_scope.dart';

/// Интерфейс для сборки приложения
abstract class IAppBuilder {
  /// Метод сборки приложения
  Future<Widget> build();

  /// Метод запуска приложения
  Widget getApp();

  /// Метод для инициализации асинхронных операций перед запуском приложения
  Future<void> init();
}

/// Реализация сборщика приложения
class AppBuilder implements IAppBuilder {
  /// Контейнер зависимостей
  late final IDiScope diScope;

  @override
  Future<Widget> build() async {
    await init();
    return getApp();
  }

  @override
  Widget getApp() {
    return App(diScope: diScope);
  }

  @override
  Future<void> init() async {
    WidgetsFlutterBinding.ensureInitialized();
    diScope = DiScope();
    await diScope.init();
  }
}
