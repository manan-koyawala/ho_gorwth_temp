import 'package:udemy_x_ho_growth/utilities/package_export.dart';

@immutable
sealed class CourseDetailsEvent {}

final class CourseDetailsLoadEvent extends CourseDetailsEvent {
  final String course_id;

  CourseDetailsLoadEvent({required this.course_id});
}
