import 'package:dio/dio.dart';
import '../../../../core/network/api_constants.dart';
import '../models/profile_model.dart';

class ProfileRepository {
  final Dio dio;

  ProfileRepository(this.dio);

  Future<ProfileModel> getProfile() async {
    try {
      final response = await dio.get(ApiConstants.profileMe);
      return ProfileModel.fromJson(response.data);
    } catch (e) {
      rethrow;
    }
  }
}
