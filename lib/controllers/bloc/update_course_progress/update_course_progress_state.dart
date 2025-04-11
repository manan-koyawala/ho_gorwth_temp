import 'package:udemy_x_ho_growth/utilities/package_export.dart';
import 'package:udemy_x_ho_growth/models/update_course_progress_model.dart';

@immutable
sealed class UpdateCourseProgressState {}

final class UpdateCourseProgressInitialState
    extends UpdateCourseProgressState {}

final class UpdateCourseProgressLoadingState
    extends UpdateCourseProgressState {}

final class UpdateCourseProgressLoadedState extends UpdateCourseProgressState {
  final UpdateCourseProgressModel updateCourseProgressModel;

  UpdateCourseProgressLoadedState({required this.updateCourseProgressModel});
}

final class UpdateCourseProgressErrorState extends UpdateCourseProgressState {
  final String errorMessage;

  UpdateCourseProgressErrorState({required this.errorMessage});
}

final class UpdateCourseProgressNoInternetState
    extends UpdateCourseProgressState {}
