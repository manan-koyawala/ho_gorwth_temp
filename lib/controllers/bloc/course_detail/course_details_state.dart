import 'package:udemy_x_ho_growth/utilities/package_export.dart';
import 'package:udemy_x_ho_growth/models/course_details_model.dart';

@immutable
sealed class CourseDetailsState {}

final class CourseDetailsInitialState extends CourseDetailsState {}

final class CourseDetailsLoadingState extends CourseDetailsState {}

final class CourseDetailsLoadedState extends CourseDetailsState {
  final CourseDetailsModel courseDetailsModel;

  CourseDetailsLoadedState({required this.courseDetailsModel});
}

final class CourseDetailsErrorState extends CourseDetailsState {
  final String errorMessage;

  CourseDetailsErrorState({required this.errorMessage});
}

final class CourseDetailsNoInternetState extends CourseDetailsState {}
