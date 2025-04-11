import 'package:udemy_x_ho_growth/utilities/package_export.dart';
import 'package:udemy_x_ho_growth/models/get_quiz_result_model.dart';

@immutable
sealed class GetQuizResultState {}

final class GetQuizResultInitialState extends GetQuizResultState {}

final class GetQuizResultLoadingState extends GetQuizResultState {}

final class GetQuizResultLoadedState extends GetQuizResultState {
  final GetQuizResultModel quizResultModel;

  GetQuizResultLoadedState({required this.quizResultModel});
}

final class GetQuizResultErrorState extends GetQuizResultState {
  final String errorMessage;

  GetQuizResultErrorState({required this.errorMessage});
}

final class GetQuizResultNoInternetState extends GetQuizResultState {}
