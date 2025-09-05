import 'package:spacex_explorer/data/api/base_api.dart';
import 'package:spacex_explorer/data/dto/launchpad_dto.dart';
import 'package:spacex_explorer/data/api/launchpad/i_launchpad_api.dart';

class LaunchpadApi extends BaseApi implements ILaunchpadApi {
  LaunchpadApi({required super.client, super.baseUrl});

  @override
  Future<LaunchpadDto> getLaunchpadById(String id) {
    return getRequest<LaunchpadDto>(
      'launchpads/$id',
      (json) => LaunchpadDto.fromJson(json as Map<String, dynamic>),
    );
  }
}
