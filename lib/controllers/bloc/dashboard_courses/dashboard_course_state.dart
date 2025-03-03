import 'package:flutter/cupertino.dart';
import 'package:udemy_x_ho_growth/models/dashboard_course_model.dart';

@immutable
sealed class DashboardCourseState {}

final class DashboardCoursesInitialState extends DashboardCourseState {}

final class DashboardCoursesLoadingState extends DashboardCourseState {}

final class DashboardCoursesLoadedState extends DashboardCourseState {
  final DashboardCoursesModel dashboardCoursesModel;

  DashboardCoursesLoadedState({required this.dashboardCoursesModel});
}

final class DashboardCoursesErrorState extends DashboardCourseState {
  final String errorMessage;

  DashboardCoursesErrorState({required this.errorMessage});
}

final class DashboardCourseNoInternetState extends DashboardCourseState {}
