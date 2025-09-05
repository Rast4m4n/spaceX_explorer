import 'dart:async';
import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:spacex_explorer/core/network/api_exception.dart';

/// Базовый класс API для всех сервисов
abstract class BaseApi {
  BaseApi({
    required this.client,
    this.baseUrl = 'https://api.spacexdata.com/v4',
  });

  final http.Client client;
  final String baseUrl;

  /// Универсальный метод для GET-запроса
  ///
  /// [path] это дополнительный путь к определённому разделу API
  ///
  /// [parser] десериализатор json в DTO
  Future<T> getRequest<T>(String path, T Function(dynamic json) parser) async {
    final uri = Uri.parse('$baseUrl/$path');
    try {
      final response = await client
          .get(uri)
          .timeout(const Duration(seconds: 20));

      if (response.statusCode >= 200 && response.statusCode < 300) {
        final decoded = jsonDecode(response.body);
        return parser(decoded);
      }
      if (response.statusCode >= 400 && response.statusCode < 500) {
        throw ApiException(
          type: ApiErrorType.client,
          statusCode: response.statusCode,
          message: 'Client error',
        );
      }
      throw ApiException(
        type: ApiErrorType.server,
        statusCode: response.statusCode,
        message: 'Server error',
      );
    } on ApiException {
      rethrow;
    } on http.ClientException catch (e) {
      throw ApiException(
        type: ApiErrorType.network,
        message: e.message,
        cause: e,
      );
    } on FormatException catch (e) {
      throw ApiException(
        type: ApiErrorType.serialization,
        message: e.message,
        cause: e,
      );
    } on TimeoutException catch (e) {
      throw ApiException(
        type: ApiErrorType.timeout,
        message: (e.message ?? 'Timeout').toString(),
        cause: e,
      );
    } catch (e) {
      throw ApiException(
        type: ApiErrorType.unknown,
        message: e.toString(),
        cause: e,
      );
    }
  }
}
