import 'package:dio/dio.dart';
import '../../../../core/network/api_constants.dart';
import '../models/login_request_model.dart';
import '../models/login_response_model.dart';
import '../models/register_request_model.dart';

class AuthRepository {
  final Dio dio;

  AuthRepository(this.dio);

  Future<LoginResponseModel> login(LoginRequestModel request) async {
    try {
      final response = await dio.post(
        ApiConstants.login,
        data: request.toJson(),
      );
      
      return LoginResponseModel.fromJson(response.data);
    } catch (e) {
      rethrow;
    }
  }

  Future<void> register(RegisterRequestModel request) async {
    try {
      await dio.post(
        ApiConstants.register,
        data: request.toJson(),
      );
    } catch (e) {
      rethrow;
    }
  }
}
