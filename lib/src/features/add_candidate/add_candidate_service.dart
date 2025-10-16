import 'package:candidate_management_frontend/src/core/api/api_client.dart';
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
    final data = {
      'first_name': firstName,
      'last_name': lastName,
      'date_of_birth': dateOfBirth.toIso8601String(),
      'phone_number': phoneNumber,
      'total_experience': totalExperience,
      if (location != null) 'location': location,
      if (email != null) 'email': email,
      if (skills != null && skills.isNotEmpty) 'skills': skills,
      if (degree != null) 'degree': degree,
      if (links != null) 'links': links,
    };

    final response = await _apiClient.post('/api/candidates/', data: data);
    return response.data;
  }
}
