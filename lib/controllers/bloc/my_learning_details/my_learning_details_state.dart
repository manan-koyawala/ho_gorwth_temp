import 'package:udemy_x_ho_growth/utilities/package_export.dart';
import 'package:udemy_x_ho_growth/models/my_course_details_model.dart';

@immutable
sealed class MyCourseDetailsState {}

final class MyCourseDetailsInitialState extends MyCourseDetailsState {}

final class MyCourseDetailsLoadingState extends MyCourseDetailsState {
  final bool callingAfterQuizResult;

  MyCourseDetailsLoadingState({required this.callingAfterQuizResult});
}

final class MyCourseDetailsLoadedState extends MyCourseDetailsState {
  final MyCourseDetailsModel myCourseDetailsModel;
  final bool callingAfterQuizResult;

  MyCourseDetailsLoadedState(
      {required this.myCourseDetailsModel,
      required this.callingAfterQuizResult});
}

final class MyCourseDetailsErrorState extends MyCourseDetailsState {
  final String errorMessage;

  MyCourseDetailsErrorState({required this.errorMessage});
}

final class MyCourseDetailsNoInternetState extends MyCourseDetailsState {}
