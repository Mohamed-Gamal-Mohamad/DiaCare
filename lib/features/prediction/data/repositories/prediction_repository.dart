import 'package:dio/dio.dart';
import '../../../../core/network/api_constants.dart';
import '../models/prediction_request_model.dart';
import '../models/prediction_response_model.dart';

class PredictionRepository {
  final Dio dio;

  PredictionRepository(this.dio);

  Future<PredictionResponseModel> predictRisk(PredictionRequestModel request) async {
    try {
      final response = await dio.post(
        ApiConstants.predict,
        data: request.toJson(),
      );
      // response.data هو { "isSuccess": true, "data": {...} }
      return PredictionResponseModel.fromJson(response.data as Map<String, dynamic>);
    } catch (e) {
      rethrow;
    }
  }
}
