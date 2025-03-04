import 'package:flutter/cupertino.dart';

@immutable
sealed class DashboardCourseEvent {}

final class DashboardCourseLoadEvent extends DashboardCourseEvent {}
