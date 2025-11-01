import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:pretty_dio_logger/pretty_dio_logger.dart';
import 'package:imp_test/core/api.dart';

class Request {
  final Dio _dio = Dio();
  // String? _authToken;
  Request() {
    updateDioInterceptors();
  }

  void updateAuthorization(String token) {
    // _authToken = token;
    _dio.options.headers["Authorization"] = "Bearer $token";
  }

  void removeAuthorization() {
    _dio.options.headers.remove("Authorization");
  }

  void updateDioInterceptors() {
    _dio.options = BaseOptions(
      baseUrl: Api.baseUrl,
      receiveDataWhenStatusError: true,
      connectTimeout: const Duration(seconds: 15),
      receiveTimeout: const Duration(seconds: 15),
      validateStatus: (value) {
        return value! <= 599;
      },
      headers: {'Accept': 'application/json'},
    );
    _dio
      ..interceptors.add(
        PrettyDioLogger(
          requestBody: kDebugMode ? true : false,
          responseBody: kDebugMode ? true : false,
          requestHeader: kDebugMode ? true : false,
        ),
      )
      ..interceptors.add(
        InterceptorsWrapper(
          onError: (DioException e, handler) {
            if (e.response?.statusCode == 402) {
              //logout user and go to login page
            }
            return handler.next(e);
          },
        ),
      );
  }

  // requests
  Future<Response> get(
    String path, {
    Map<String, dynamic>? queryParameters,
  }) async {
    return await _dio.get(path, queryParameters: queryParameters);
  }

  Future<Response> post(String path, {Object? data}) async {
    return await _dio.post(path, data: data);
  }

  Future<Response> put(String path, {Object? data}) async {
    return await _dio.put(path, data: data);
  }

  Future<Response> delete(String path) async {
    return await _dio.delete(path);
  }

  Future<Response> download(String path, String savePath) async {
    return await _dio.download(path, savePath);
  }
}
