import 'package:dio/dio.dart';
import '../storage/secure_storage_helper.dart';
import 'api_constants.dart';

class AuthInterceptor extends Interceptor {
  final SecureStorageHelper secureStorage;

  /// Called when the server returns 401 Unauthorized.
  final void Function()? onUnauthorized;

  AuthInterceptor(this.secureStorage, {this.onUnauthorized});

  @override
  Future<void> onRequest(
    RequestOptions options,
    RequestInterceptorHandler handler,
  ) async {
    // Don't add token for login or register endpoints
    final isAuthPath = options.path.contains(ApiConstants.login) || 
                       options.path.contains(ApiConstants.register);

    if (!isAuthPath) {
      final token = await secureStorage.getToken();
      if (token != null && token.isNotEmpty) {
        options.headers['Authorization'] = 'Bearer $token';
      }
    }
    
    // Ensure standard headers
    options.headers['Content-Type'] = 'application/json';
    options.headers['Accept'] = 'application/json';
    
    return handler.next(options);
  }

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) {
    // Trigger logout on 401, but NOT for login requests
    if (err.response?.statusCode == 401) {
      final isLoginPath = err.requestOptions.path.contains(ApiConstants.login);
      if (!isLoginPath) {
        onUnauthorized?.call();
      }
    }
    return handler.next(err);
  }
}
