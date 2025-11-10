import 'dart:convert';
import 'dart:io' show Platform;

import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../services/toaster_service.dart';

class ApiClient extends ChangeNotifier {
  late final Dio _dio;
  bool _isLoading = false;
  int _activeRequests = 0;
  bool _authInitialized = false;

  bool get isLoading => _isLoading;

  String? _accessToken;
  Map<String, dynamic>? _user;

  String? get accessToken => _accessToken;
  Map<String, dynamic>? get currentUser => _user;

  /// True when stored auth (if any) has been loaded from disk.
  bool get authInitialized => _authInitialized;

  // static String base = "http://localhost:8000";
  // static String baseAndroid = "http://10.0.2.2:8000";
  static String base = "https://candidatemanagement-yw99.onrender.com";
  static String baseAndroid = "https://candidatemanagement-yw99.onrender.com";

  // Get the correct base URL based on platform
  static String get baseUrl {
    // For Android emulator, use 10.0.2.2 to access host machine's localhost
    // For iOS simulator and web, use localhost
    if (!kIsWeb && Platform.isAndroid) {
      return baseAndroid;
    }
    return base;
  }

  ApiClient({Dio? dio}) {
    _dio =
        dio ??
        Dio(
          BaseOptions(
            baseUrl: baseUrl,
            connectTimeout: const Duration(seconds: 30),
            receiveTimeout: const Duration(seconds: 30),
            headers: {
              'Content-Type': 'application/json',
              'Accept': 'application/json',
            },
          ),
        );

    // Add interceptor for loading state and attach auth header
    _dio.interceptors.add(
      InterceptorsWrapper(
        onRequest: (options, handler) {
          // Attach bearer token if available
          if (_accessToken != null) {
            options.headers['Authorization'] = 'Bearer $_accessToken';
          }

          _activeRequests++;
          _updateLoadingState();
          return handler.next(options);
        },
        onResponse: (response, handler) {
          _activeRequests--;
          _updateLoadingState();
          return handler.next(response);
        },
        onError: (error, handler) {
          _activeRequests--;
          _updateLoadingState();
          // Show a persistent error toast with a friendly message
          try {
            final message = _extractErrorMessage(error);
            if (message != null && message.isNotEmpty) {
              ToasterService.showError(message);
            }
          } catch (_) {}
          return handler.next(error);
        },
      ),
    );

    // Add logging interceptor for debugging
    if (kDebugMode) {
      _dio.interceptors.add(
        LogInterceptor(
          requestBody: true,
          responseBody: true,
          error: true,
          requestHeader: true,
          responseHeader: false,
        ),
      );
    }

    // Load stored auth if present (fire-and-forget)
    _loadAuthFromStorage();
  }

  void _updateLoadingState() {
    final newLoadingState = _activeRequests > 0;
    if (_isLoading != newLoadingState) {
      _isLoading = newLoadingState;
      notifyListeners();
    }
  }

  Future<void> _loadAuthFromStorage() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final token = prefs.getString('access_token');
      final userJson = prefs.getString('user');
      if (token != null && token.isNotEmpty) {
        _accessToken = token;
        _dio.options.headers['Authorization'] = 'Bearer $_accessToken';
      }
      if (userJson != null && userJson.isNotEmpty) {
        _user = jsonDecode(userJson) as Map<String, dynamic>;
      }
      // notify listeners if necessary
      _authInitialized = true;
      notifyListeners();
    } catch (e) {
      if (kDebugMode) {
        print('Failed to load auth from storage: $e');
      }
      _authInitialized = true;
      notifyListeners();
    }
  }

  Future<Response> get(
    String path, {
    Map<String, dynamic>? queryParameters,
    Options? options,
  }) async {
    return await _dio.get(
      path,
      queryParameters: queryParameters,
      options: options,
    );
  }

  Future<Response> post(
    String path, {
    dynamic data,
    Map<String, dynamic>? queryParameters,
    Options? options,
  }) async {
    return await _dio.post(
      path,
      data: data,
      queryParameters: queryParameters,
      options: options,
    );
  }

  Future<Response> put(
    String path, {
    dynamic data,
    Map<String, dynamic>? queryParameters,
    Options? options,
  }) async {
    return await _dio.put(
      path,
      data: data,
      queryParameters: queryParameters,
      options: options,
    );
  }

  Future<Response> delete(
    String path, {
    dynamic data,
    Map<String, dynamic>? queryParameters,
    Options? options,
  }) async {
    return await _dio.delete(
      path,
      data: data,
      queryParameters: queryParameters,
      options: options,
    );
  }

  /// Call the login endpoint, persist token and user, and set auth header.
  /// Returns the raw response data (map) on success.
  Future<Map<String, dynamic>> login({
    required String email,
    required String password,
  }) async {
    final response = await post(
      '/api/auth/login',
      data: {'email': email, 'password': password},
    );

    final data = response.data;
    if (data == null || data is! Map<String, dynamic>) {
      throw Exception('Invalid login response');
    }

    final token = data['access_token'] as String?;
    final user = data['user'] as Map<String, dynamic>?;
    if (token == null || user == null) {
      throw Exception('Missing token or user in login response');
    }

    _accessToken = token;
    _user = user;

    // persist
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString('access_token', token);
      await prefs.setString('user', jsonEncode(user));
    } catch (e) {
      if (kDebugMode) print('Failed to persist auth: $e');
    }

    // set default header for future requests
    _dio.options.headers['Authorization'] = 'Bearer $token';
    notifyListeners();

    return data;
  }

  /// Clears stored auth and removes header
  Future<void> logout() async {
    _accessToken = null;
    _user = null;
    _dio.options.headers.remove('Authorization');
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.remove('access_token');
      await prefs.remove('user');
    } catch (e) {
      if (kDebugMode) print('Failed to clear persisted auth: $e');
    }
    notifyListeners();
  }

  void updateBaseUrl(String baseUrl) {
    _dio.options.baseUrl = baseUrl;
  }

  String? _extractErrorMessage(DioException error) {
    // Network or timeout errors
    switch (error.type) {
      case DioExceptionType.connectionTimeout:
      case DioExceptionType.sendTimeout:
      case DioExceptionType.receiveTimeout:
        return 'Request timed out. Please try again.';
      case DioExceptionType.connectionError:
        return 'Network error. Please check your connection.';
      case DioExceptionType.cancel:
        return null; // don't toast on cancellations
      case DioExceptionType.badCertificate:
        return 'Bad certificate encountered.';
      case DioExceptionType.badResponse:
      case DioExceptionType.unknown:
        break; // handled below
    }

    final res = error.response;
    if (res != null) {
      final data = res.data;
      // Common API error shapes
      if (data is Map) {
        // FastAPI style: {"detail": "..."} or {"detail": [{...}]}
        final detail = data['detail'];
        if (detail is String) return detail;
        if (detail is List && detail.isNotEmpty) {
          final first = detail.first;
          if (first is Map && first['msg'] is String) {
            return first['msg'] as String;
          }
          if (first is String) return first;
        }
        // Generic {"message": "..."} or {"error": "..."}
        if (data['message'] is String) return data['message'] as String;
        if (data['error'] is String) return data['error'] as String;
      }
      if (data is String && data.isNotEmpty) {
        return data;
      }
      // Fallback with status code
      return 'Request failed (${res.statusCode ?? 'error'}). Please try again.';
    }

    // Last fallback to error message
    return error.message;
  }
}
