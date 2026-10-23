
import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';

class DioClient {
  final Dio dio = Dio(
    BaseOptions(
      baseUrl: 'https://www.plantsolve.com/api/v1',
      connectTimeout: const Duration(seconds: 15),
      receiveTimeout: const Duration(seconds: 15),
      headers: {'Accept': 'application/json'},
    ),
  );

  Future<Response> get(String path) async {
    try {
      final response = await dio.get(path);

      debugPrint('API Endpoint: ${response.requestOptions.uri}');
      debugPrint('API Status: ${response.statusCode}');

      return response;
    } on DioException catch (error) {
      debugPrint('API Endpoint: ${error.requestOptions.uri}');
      debugPrint('API Error: ${error.message}');
      debugPrint('API Status: ${error.response?.statusCode}');
      debugPrint('API Response: ${error.response?.data}');

      rethrow;
    }
  }
}
