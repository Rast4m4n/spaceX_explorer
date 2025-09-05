import 'dart:ui_web' as ui;
import 'package:web/web.dart' as web;
import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:flutter/material.dart';

/// Виджет отображения картинок на всех платформах
///
/// Для веба отдельно внедрён HtmlElementView, чтобы избежать CORS ошибок
///
/// [imageUrl] http ссылка на изображение
class UniversalImage extends StatelessWidget {
  final String imageUrl;
  final double size;
  final BoxFit fit;

  const UniversalImage({
    super.key,
    required this.imageUrl,
    this.size = 40,
    this.fit = BoxFit.cover,
  });

  @override
  Widget build(BuildContext context) {
    // Проверяем, если платформа веб, то отображаем картинку через html,
    // Чтобы не ловить ошибку CORS
    if (kIsWeb) {
      final viewType = imageUrl;
      try {
        ui.platformViewRegistry.registerViewFactory(
          viewType,
          (int viewId) =>
              web.HTMLImageElement()
                ..src = imageUrl
                ..style.width = '100%'
                ..style.height = '100%',
        );
      } catch (error) {
        throw Exception("Ошибка подгрузки изображения: $error");
      }

      return ClipRect(
        child: SizedBox(
          width: size,
          height: size,
          child: HtmlElementView(viewType: viewType),
        ),
      );
    } else {
      return ClipRect(
        child: Image.network(imageUrl, width: size, height: size, fit: fit),
      );
    }
  }
}
