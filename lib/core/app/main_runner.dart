import 'package:flutter/material.dart';

/// Класс запуска приложения
// Здесь отдельно можно прописать своё логирование в окружении приложения
mixin MainRunner {
  static void run({required Future<Widget> Function() appBuilder}) async {
    runApp(await appBuilder.call());
  }
}
