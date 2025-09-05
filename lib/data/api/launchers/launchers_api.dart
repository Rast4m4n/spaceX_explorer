import 'package:spacex_explorer/data/api/base_api.dart';
import 'package:spacex_explorer/data/dto/launch_dto.dart';
import 'package:spacex_explorer/data/api/launchers/i_launchers_api.dart';

class LaunchersApi extends BaseApi implements ILaunchersApi {
  LaunchersApi({required super.client, super.baseUrl});

  @override
  Future<List<LaunchDto>> getLaunches() {
    return getRequest<List<LaunchDto>>(
      'launches',
      (json) =>
          (json as List<dynamic>)
              .map((e) => LaunchDto.fromJson(e as Map<String, dynamic>))
              .toList(),
    );
  }

  @override
  Future<LaunchDto> getLaunchById(String id) {
    return getRequest<LaunchDto>(
      'launches/$id',
      (json) => LaunchDto.fromJson(json as Map<String, dynamic>),
    );
  }
}
