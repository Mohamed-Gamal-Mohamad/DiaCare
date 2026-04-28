import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'api_constants.dart';
import 'auth_interceptor.dart';
import '../storage/secure_storage_helper.dart';

class DioClient {
  late final Dio dio;

  /// [onUnauthorized] is called whenever any API request returns HTTP 401.
  /// Pass a callback that performs logout + navigation to the login screen.
  DioClient(SecureStorageHelper secureStorage, {void Function()? onUnauthorized}) {
    dio = Dio(
      BaseOptions(
        baseUrl: ApiConstants.baseUrl,
        connectTimeout: const Duration(seconds: 20),
        receiveTimeout: const Duration(seconds: 20),
        headers: {
          'Content-Type': 'application/json',
          'Accept': 'application/json',
        },
      ),
    );

    // Remove forbidden headers on Flutter Web
    if (kIsWeb) {
      dio.options.headers.remove('User-Agent');
    }

    // Add AuthInterceptor FIRST to ensure token is attached before other processing
    dio.interceptors.add(
      AuthInterceptor(secureStorage, onUnauthorized: onUnauthorized),
    );

    // Debug logging
    if (kDebugMode) {
      dio.interceptors.add(
        LogInterceptor(
          responseBody: true,
          requestBody: true,
          requestHeader: true,
          responseHeader: true,
        ),
      );
    }
  }
}
