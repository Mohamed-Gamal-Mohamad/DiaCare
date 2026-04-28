import 'package:dio/dio.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';
import '../../data/repositories/auth_repository.dart';
import '../../../../core/storage/secure_storage_helper.dart';
import '../../data/models/login_request_model.dart';
import '../../data/models/register_request_model.dart';

part 'auth_state.dart';

class AuthCubit extends Cubit<AuthState> {
  final AuthRepository authRepository;
  final SecureStorageHelper secureStorage;

  AuthCubit({required this.authRepository, required this.secureStorage}) : super(AuthInitial());

  Future<void> login(String email, String password) async {
    emit(AuthLoading());
    try {
      final response = await authRepository.login(
        LoginRequestModel(email: email, password: password),
      );
      
      await secureStorage.saveToken(response.token);
      
      emit(AuthSuccess());
    } on DioException catch (e) {
      String errorMessage = "Server Error: Please try again later.";
      
      if (e.response == null || e.response?.statusCode == 0 || e.type == DioExceptionType.connectionError) {
        errorMessage = "Web Security Error: Please run browser with --disable-web-security.";
      } else if (e.response?.statusCode == 401 || e.response?.statusCode == 400) {
        errorMessage = "Invalid Email or Password. Please try again.";
      } else if (e.response?.statusCode == 405) {
        errorMessage = "Method Not Allowed: Check API Endpoint configuration.";
      } else if (e.response?.statusCode == 500) {
        errorMessage = "Server Error: Please try again later.";
      }
      
      emit(AuthFailure(errorMessage));
    } catch (e) {
      emit(AuthFailure("An unexpected error occurred."));
    }
  }

  Future<void> logout() async {
    await secureStorage.deleteToken();
    emit(AuthInitial());
  }

  /// Called by the global 401 handler to reset auth state without an async flow.
  void emitInitial() => emit(AuthInitial());

  Future<void> register(RegisterRequestModel request) async {
    emit(AuthRegisterLoading());
    try {
      await authRepository.register(request);
      emit(AuthRegisterSuccess());
    } on DioException catch (e) {
      String errorMessage = "Server Error: Please try again later.";
      
      if (e.response == null || e.response?.statusCode == 0 || e.type == DioExceptionType.connectionError) {
        errorMessage = "Web Security Error: Please run browser with --disable-web-security.";
      } else if (e.response?.statusCode == 400) {
        errorMessage = "Registration Failed. Please check your inputs.";
      } else if (e.response?.statusCode == 405) {
        errorMessage = "Method Not Allowed: Check API Endpoint configuration.";
      } else if (e.response?.statusCode == 500) {
        errorMessage = "Server Error: Please try again later.";
      }
      
      emit(AuthFailure(errorMessage));
    } catch (e) {
      emit(AuthFailure("An unexpected error occurred."));
    }
  }
}
