import 'package:udemy_x_ho_growth/utilities/package_export.dart';

@immutable
sealed class SubmitQuizState {}

final class SubmitQuizInitialState extends SubmitQuizState {}

final class SubmitQuizLoadingState extends SubmitQuizState {}

final class SubmitQuizLoadedState extends SubmitQuizState {}

final class SubmitQuizErrorState extends SubmitQuizState {
  final String errorMessage;

  SubmitQuizErrorState({required this.errorMessage});
}

final class SubmitQuizNoInternetState extends SubmitQuizState {}
