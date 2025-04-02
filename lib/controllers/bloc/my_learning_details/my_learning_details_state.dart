import 'package:udemy_x_ho_growth/utilities/package_export.dart';
import 'package:udemy_x_ho_growth/models/my_course_details_model.dart';

@immutable
sealed class MyCourseDetailsState {}

final class MyCourseDetailsInitialState extends MyCourseDetailsState {}

final class MyCourseDetailsLoadingState extends MyCourseDetailsState {}

final class MyCourseDetailsLoadedState extends MyCourseDetailsState {
  final MyCourseDetailsModel myCourseDetailsModel;

  MyCourseDetailsLoadedState({required this.myCourseDetailsModel});
}

final class MyCourseDetailsErrorState extends MyCourseDetailsState {
  final String errorMessage;

  MyCourseDetailsErrorState({required this.errorMessage});
}

final class MyCourseDetailsNoInternetState extends MyCourseDetailsState {}
