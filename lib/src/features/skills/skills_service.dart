import 'package:candidate_management_frontend/src/core/api/api_client.dart';

import 'models.dart';

class SkillsService {
  final ApiClient _apiClient;

  SkillsService(this._apiClient);

  Future<SkillListResponse> getAllSkills({
    int page = 1,
    int pageSize = 10,
    String? category,
    String? search,
    String sortBy = 'name',
    String sortOrder = 'asc',
  }) async {
    final response = await _apiClient.get(
      '/api/skills/',
      queryParameters: {
        'page': page,
        'page_size': pageSize,
        if (category != null) 'category': category,
        if (search != null) 'search': search,
        'sort_by': sortBy,
        'sort_order': sortOrder,
      },
    );
    return SkillListResponse.fromJson(response.data);
  }

  Future<SkillResponse> getSkill(String id) async {
    final response = await _apiClient.get('/api/skills/$id');
    return SkillResponse.fromJson(response.data);
  }

  Future<SkillResponse> createSkill(SkillCreate skill) async {
    final response = await _apiClient.post(
      '/api/skills/',
      data: skill.toJson(),
    );
    return SkillResponse.fromJson(response.data);
  }

  Future<SkillResponse> updateSkill(String id, SkillUpdate updates) async {
    final response = await _apiClient.put(
      '/api/skills/$id',
      data: updates.toJson(),
    );
    return SkillResponse.fromJson(response.data);
  }

  Future<List<String>> getAllSkillNames() async {
    final response = await _apiClient.get('/api/skills/names');
    return List<String>.from(response.data);
  }

  Future<List<SkillResponse>> bulkCreateSkills(List<SkillCreate> skills) async {
    final response = await _apiClient.post(
      '/api/skills/bulk',
      data: skills.map((s) => s.toJson()).toList(),
    );
    return (response.data as List)
        .map((e) => SkillResponse.fromJson(e))
        .toList();
  }
}
