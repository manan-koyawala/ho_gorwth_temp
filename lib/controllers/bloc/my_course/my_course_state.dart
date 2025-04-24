import 'package:flutter/cupertino.dart';
import 'package:udemy_x_ho_growth/models/my_course_model.dart';

@immutable
sealed class MyCourseState {}

final class MyCourseInitialState extends MyCourseState {}

final class MyCourseLoadingState extends MyCourseState {
  final bool callingFromDetailsPage;

  MyCourseLoadingState({required this.callingFromDetailsPage});
}

final class MyCourseLoadedState extends MyCourseState {
  final MyCourseModel myCourseModel;

  MyCourseLoadedState({required this.myCourseModel});
}

final class MyCourseErrorState extends MyCourseState {
  final String errorMessage;

  MyCourseErrorState({required this.errorMessage});
}

final class MyCourseNoInternetState extends MyCourseState {}
