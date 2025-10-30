import 'dart:io';
import 'package:dio/dio.dart';
import 'package:pretty_dio_logger/pretty_dio_logger.dart';

enum APIType { public, private }

class ApiResponse<T> {
  ApiResponse.success(this.data, {this.statusCode}) : error = null;
  ApiResponse.failure(this.error, {this.statusCode}) : data = null;

  final T? data;
  final int? statusCode;
  final DioException? error;

  bool get isSuccess => error == null;
}

class ApiClient {
  late Dio _dio;

  ApiClient({required String baseUrl}) {
    final options = BaseOptions(
      baseUrl: baseUrl,
      connectTimeout: const Duration(seconds: 30),
      receiveTimeout: const Duration(seconds: 30),
      headers: {
        HttpHeaders.contentTypeHeader: 'application/json',
      },
      validateStatus: (status) => true,
    );

    _dio = Dio(options)
      ..interceptors.add(PrettyDioLogger(
        requestBody: true,
        requestHeader: true,
        responseBody: false,
      ));
  }

  /// GET request
  Future<ApiResponse<dynamic>> get({
    required String path,
    Map<String, dynamic>? query,
    Map<String, dynamic>? headers,
  }) async {
    try {
      final response = await _dio.get(
        path,
        queryParameters: query,
        options: Options(headers: headers),
      );
      return ApiResponse.success(response.data, statusCode: response.statusCode);
    } on DioException catch (e) {
      return ApiResponse.failure(e, statusCode: e.response?.statusCode);
    }
  }

  /// POST request
  Future<ApiResponse<dynamic>> post({
    required String path,
    dynamic data,
    Map<String, dynamic>? query,
    Map<String, dynamic>? headers,
  }) async {
    try {
      final response = await _dio.post(
        path,
        data: data,
        queryParameters: query,
        options: Options(headers: headers),
      );
      return ApiResponse.success(response.data, statusCode: response.statusCode);
    } on DioException catch (e) {
      return ApiResponse.failure(e, statusCode: e.response?.statusCode);
    }
  }

  /// PUT request
  Future<ApiResponse<dynamic>> put({
    required String path,
    dynamic data,
    Map<String, dynamic>? query,
    Map<String, dynamic>? headers,
  }) async {
    try {
      final response = await _dio.put(
        path,
        data: data,
        queryParameters: query,
        options: Options(headers: headers),
      );
      return ApiResponse.success(response.data, statusCode: response.statusCode);
    } on DioException catch (e) {
      return ApiResponse.failure(e, statusCode: e.response?.statusCode);
    }
  }

  /// DELETE request
  Future<ApiResponse<dynamic>> delete({
    required String path,
    Map<String, dynamic>? query,
    Map<String, dynamic>? headers,
  }) async {
    try {
      final response = await _dio.delete(
        path,
        queryParameters: query,
        options: Options(headers: headers),
      );
      return ApiResponse.success(response.data, statusCode: response.statusCode);
    } on DioException catch (e) {
      return ApiResponse.failure(e, statusCode: e.response?.statusCode);
    }
  }
}
