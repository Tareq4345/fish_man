import 'package:dio/dio.dart';
import 'package:hive/hive.dart';

import 'auth_token_interceptor.dart';

class DioClient {
  static Dio create({required String baseUrl, required Box authBox}) {
    final dio = Dio(
      BaseOptions(
        baseUrl: baseUrl,
        connectTimeout: const Duration(seconds: 20),
        receiveTimeout: const Duration(seconds: 20),
        headers: {'Content-Type': 'application/json'},
      ),
    );

    dio.interceptors.add(AuthTokenInterceptor(authBox));
    dio.interceptors.add(LogInterceptor(requestBody: true, responseBody: true));
    return dio;
  }
}
