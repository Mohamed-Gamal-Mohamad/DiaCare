part of 'prediction_cubit.dart';

abstract class PredictionState extends Equatable {
  const PredictionState();

  @override
  List<Object> get props => [];
}

class PredictionInitial extends PredictionState {}

class PredictionLoading extends PredictionState {}

class PredictionSuccess extends PredictionState {
  final PredictionResponseModel response;

  const PredictionSuccess(this.response);

  @override
  List<Object> get props => [response];
}

class PredictionFailure extends PredictionState {
  final String message;

  const PredictionFailure(this.message);

  @override
  List<Object> get props => [message];
}
