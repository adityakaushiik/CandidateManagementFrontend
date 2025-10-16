import 'package:candidate_management_frontend/src/core/api/api_client.dart';
import 'package:candidate_management_frontend/src/core/constants/common_constants.dart';

import 'models.dart';

class SubAdminsService {
  final ApiClient _apiClient;
  SubAdminsService(this._apiClient);

  Future<UserSearchResponse> searchSubAdmins({
    required String query,
    int page = 1,
    int pageSize = 20,
  }) async {
    final response = await _apiClient.get(
      '/api/search/users',
      queryParameters: {
        'q': query,
        'page': page,
        'page_size': pageSize,
        'role_id': UserRoles.subAdmin.id, // SUB_ADMIN role per UserRoles
      },
    );
    return UserSearchResponse.fromJson(response.data as Map<String, dynamic>);
  }
}
