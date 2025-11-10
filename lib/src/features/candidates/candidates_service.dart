import 'package:candidate_management_frontend/src/core/api/api_client.dart';

import 'models.dart';

class CandidatesService {
  final ApiClient _apiClient;

  CandidatesService(this._apiClient);

  Future<List<UserWithCandidateResponse>> getAllCandidates({
    int page = 1,
    int pageSize = 10,
    String? skill,
    String? location,
    double? minExperience,
    String sortBy = 'created_at',
    String sortOrder = 'desc',
  }) async {
    final response = await _apiClient.get(
      '/api/users/',
      queryParameters: {
        'page': page,
        'page_size': pageSize,
        'role_id': 3, // candidate role
        // other filters not in API, perhaps remove or adjust
      },
    );
    final data = response.data as List<dynamic>;
    return data
        .map(
          (e) => UserWithCandidateResponse.fromJson(e as Map<String, dynamic>),
        )
        .toList();
  }

  Future<List<UserWithCandidateResponse>> searchCandidates({
    required String query,
    int page = 1,
    int pageSize = 20,
    String? location,
    double? minExperience,
  }) async {
    final response = await _apiClient.get(
      '/api/search/users',
      queryParameters: {
        'q': query,
        'page': page,
        'page_size': pageSize,
        'role_id': 3, // candidate role
      },
    );
    final data = response.data as List<dynamic>;
    return data
        .map(
          (e) => UserWithCandidateResponse.fromJson(e as Map<String, dynamic>),
        )
        .toList();
  }

  Future<UserWithCandidateResponse> getCandidate(String userId) async {
    final response = await _apiClient.get('/api/users/$userId');
    return UserWithCandidateResponse.fromJson(response.data);
  }

  Future<UserWithCandidateResponse> createCandidate(
    UserWithCandidateCreate candidate,
  ) async {
    final response = await _apiClient.post(
      '/api/candidates/user_with_candidate',
      data: candidate.toJson(),
    );
    return UserWithCandidateResponse.fromJson(response.data);
  }

  Future<CandidateResponse> updateCandidate(
    String candidateId,
    CandidateUpdate updates,
  ) async {
    final response = await _apiClient.put(
      '/api/candidates/$candidateId',
      data: updates.toJson(),
    );
    return CandidateResponse.fromJson(response.data);
  }
}
