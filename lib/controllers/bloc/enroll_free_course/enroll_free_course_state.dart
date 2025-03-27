import 'package:udemy_x_ho_growth/utilities/package_export.dart';

@immutable
sealed class EnrollFreeCourseState {}

final class EnrollFreeCourseInitialState extends EnrollFreeCourseState {}

final class EnrollFreeCourseLoadingState extends EnrollFreeCourseState {}

final class EnrollFreeCourseLoadedState extends EnrollFreeCourseState {
  // final EnrollFreeCourseModel EnrollFreeCourseModel;

  // EnrollFreeCourseLoadedState({required this.EnrollFreeCourseModel});
}

final class EnrollFreeCourseErrorState extends EnrollFreeCourseState {
  final String errorMessage;

  EnrollFreeCourseErrorState({required this.errorMessage});
}

final class EnrollFreeCourseNoInternetState extends EnrollFreeCourseState {}
