import 'package:candidate_management_frontend/src/core/api/api_client.dart';

import 'models.dart';

class CandidatesService {
  final ApiClient _apiClient;

  CandidatesService(this._apiClient);

  Future<CandidateListResponse> getAllCandidates({
    int page = 1,
    int pageSize = 10,
    String? skill,
    String? location,
    double? minExperience,
    String sortBy = 'created_at',
    String sortOrder = 'desc',
  }) async {
    final response = await _apiClient.get(
      '/api/candidates/',
      queryParameters: {
        'page': page,
        'page_size': pageSize,
        if (skill != null) 'skill': skill,
        if (location != null) 'location': location,
        if (minExperience != null) 'min_experience': minExperience,
        'sort_by': sortBy,
        'sort_order': sortOrder,
      },
    );
    return CandidateListResponse.fromJson(response.data);
  }

  Future<CandidateListResponse> searchCandidates({
    required String query,
    int page = 1,
    int pageSize = 20,
    String? location,
    double? minExperience,
  }) async {
    final response = await _apiClient.get(
      '/api/search/candidates',
      queryParameters: {
        'q': query,
        'page': page,
        'page_size': pageSize,
        if (location != null) 'location': location,
        if (minExperience != null) 'min_experience': minExperience,
      },
    );

    final data = response.data as Map<String, dynamic>;
    final results = (data['results'] as List<dynamic>)
        .map((e) => CandidateResponse.fromJson(e as Map<String, dynamic>))
        .toList();
    return CandidateListResponse(
      total: data['total'] as int,
      page: data['page'] as int,
      pageSize: data['page_size'] as int,
      candidates: results,
    );
  }

  Future<CandidateResponse> getCandidate(String id) async {
    final response = await _apiClient.get('/api/candidates/$id');
    return CandidateResponse.fromJson(response.data);
  }

  Future<CandidateResponse> createCandidate(CandidateCreate candidate) async {
    final response = await _apiClient.post(
      '/api/candidates/',
      data: candidate.toJson(),
    );
    return CandidateResponse.fromJson(response.data);
  }

  Future<CandidateResponse> updateCandidate(
    String id,
    Map<String, dynamic> updates,
  ) async {
    final response = await _apiClient.put('/api/candidates/$id', data: updates);
    return CandidateResponse.fromJson(response.data);
  }

  Future<void> deleteCandidate(String id) async {
    await _apiClient.delete('/api/candidates/$id');
  }
}
