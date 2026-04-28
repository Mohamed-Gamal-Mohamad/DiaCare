import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';
import '../../data/models/prediction_request_model.dart';
import '../../data/models/prediction_response_model.dart';
import '../../data/repositories/prediction_repository.dart';

part 'prediction_state.dart';

class PredictionCubit extends Cubit<PredictionState> {
  final PredictionRepository predictionRepository;

  PredictionCubit({required this.predictionRepository}) : super(PredictionInitial());

  Future<void> predictRisk(PredictionRequestModel request) async {
    emit(PredictionLoading());
    try {
      final response = await predictionRepository.predictRisk(request);
      emit(PredictionSuccess(response));
    } catch (e) {
      emit(PredictionFailure(e.toString()));
    }
  }

  /// إعادة الـ state للأول عشان المستخدم يعمل assessment جديد
  void reset() => emit(PredictionInitial());
}
