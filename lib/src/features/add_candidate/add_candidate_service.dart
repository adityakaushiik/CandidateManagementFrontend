import 'package:candidate_management_frontend/src/core/api/api_client.dart';
import 'package:candidate_management_frontend/src/features/candidates/models.dart';
import 'package:dio/dio.dart';

class AddCandidateService {
  final ApiClient _apiClient;

  AddCandidateService(this._apiClient);

  Future<Map<String, dynamic>> parseResume({
    String? filePath,
    List<int>? bytes,
    required String fileName,
  }) async {
    final formData = FormData.fromMap({
      'file': bytes != null
          ? MultipartFile.fromBytes(bytes, filename: fileName)
          : await MultipartFile.fromFile(filePath!, filename: fileName),
    });

    final response = await _apiClient.post('/api/resume/parse', data: formData);
    return response.data;
  }

  Future<Map<String, dynamic>> createCandidate({
    required String firstName,
    required String lastName,
    required DateTime dateOfBirth,
    required String phoneNumber,
    required int totalExperience,
    String? location,
    String? email,
    List<String>? skills,
    String? degree,
    Map<String, dynamic>? links,
  }) async {
    final data = UserWithCandidateCreate(
      firstName: firstName,
      lastName: lastName,
      email: email ?? '',
      phoneNumber: phoneNumber,
      roleId: 3,
      location: location,
      dateOfBirth: dateOfBirth,
      experienceYears: totalExperience.toDouble(),
      skills: skills,
      links: links != null
          ? [
              if (links['linkedin'] != null)
                Links(url: links['linkedin'] as String, name: 'linkedin'),
              if (links['github'] != null)
                Links(url: links['github'] as String, name: 'github'),
              if (links['portfolio'] != null)
                Links(url: links['portfolio'] as String, name: 'portfolio'),
              if (links['other'] != null && links['other'] is List)
                for (var url in links['other'] as List)
                  if (url != null && url is String && url.isNotEmpty)
                    Links(url: url, name: null),
            ]
          : null,
    );

    final response = await _apiClient.post(
      '/api/candidates/user_with_candidate',
      data: data.toJson(),
    );
    return response.data;
  }
}
