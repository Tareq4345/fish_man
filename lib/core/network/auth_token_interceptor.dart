import 'package:dio/dio.dart';
import 'package:fish_man/core/constants/hive_keys.dart';
import 'package:hive/hive.dart';

class AuthTokenInterceptor extends Interceptor {
  final Box authBox;
  AuthTokenInterceptor(this.authBox);

  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    final data = authBox.get(HiveKeys.user);
    if (data is Map &&
        data['token'] is String &&
        (data['token'] as String).isNotEmpty) {
      options.headers['Authorization'] = 'Bearer ${data['token']}';
    }
    super.onRequest(options, handler);
  }
}
