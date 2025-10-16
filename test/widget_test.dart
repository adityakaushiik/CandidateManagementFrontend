import 'dart:convert';

import 'package:candidate_management_frontend/main.dart';
import 'package:candidate_management_frontend/src/core/api/api_client.dart';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';

class _FakeAdapter implements HttpClientAdapter {
  @override
  void close({bool force = false}) {}

  @override
  Future<ResponseBody> fetch(
    RequestOptions options,
    Stream<List<int>>? requestStream,
    Future<void>? cancelFuture,
  ) async {
    // Minimal fake responses per endpoint
    if (options.path.startsWith('/api/candidates/')) {
      final body = jsonEncode({
        'total': 0,
        'page': 1,
        'page_size': 20,
        'candidates': [],
      });
      return ResponseBody.fromString(
        body,
        200,
        headers: {
          Headers.contentTypeHeader: [Headers.jsonContentType],
        },
      );
    }
    if (options.path.startsWith('/api/skills/')) {
      final body = jsonEncode({
        'total': 0,
        'page': 1,
        'page_size': 20,
        'skills': [],
      });
      return ResponseBody.fromString(
        body,
        200,
        headers: {
          Headers.contentTypeHeader: [Headers.jsonContentType],
        },
      );
    }
    // default OK empty JSON
    return ResponseBody.fromString(
      '{}',
      200,
      headers: {
        Headers.contentTypeHeader: [Headers.jsonContentType],
      },
    );
  }
}

void main() {
  testWidgets('App loads and shows Candidates header', (
    WidgetTester tester,
  ) async {
    final dio = Dio(BaseOptions(baseUrl: 'http://test'))
      ..httpClientAdapter = _FakeAdapter();
    final api = ApiClient(dio: dio);

    await tester.pumpWidget(
      ChangeNotifierProvider<ApiClient>.value(
        value: api,
        child: const MaterialApp(home: HomeShell()),
      ),
    );

    // Let async requests and animations settle
    await tester.pumpAndSettle();

    expect(find.text('Candidates'), findsWidgets);
  });
}
