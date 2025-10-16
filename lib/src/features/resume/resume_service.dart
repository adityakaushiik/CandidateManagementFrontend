import 'package:candidate_management_frontend/src/core/api/api_client.dart';
import 'package:dio/dio.dart';

class ResumeService {
  final ApiClient _apiClient;

  ResumeService(this._apiClient);

  Future<Map<String, dynamic>> parseResume(String filePath) async {
    final formData = FormData.fromMap({
      'file': await MultipartFile.fromFile(filePath),
    });

    final response = await _apiClient.post('/api/resume/parse', data: formData);
    return response.data;
  }
}
