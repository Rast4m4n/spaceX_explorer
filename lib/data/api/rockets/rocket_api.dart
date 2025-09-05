import 'package:spacex_explorer/data/api/base_api.dart';
import 'package:spacex_explorer/data/dto/rocket_dto.dart';
import 'package:spacex_explorer/data/api/rockets/i_rocket_api.dart';

/// Реализаци API для работы с данными о ракетах
class RocketApi extends BaseApi implements IRocketApi {
  RocketApi({required super.client, super.baseUrl});

  @override
  Future<RocketDto> getRocketById(String id) {
    return getRequest<RocketDto>(
      'rockets/$id',
      (json) => RocketDto.fromJson(json as Map<String, dynamic>),
    );
  }
}
