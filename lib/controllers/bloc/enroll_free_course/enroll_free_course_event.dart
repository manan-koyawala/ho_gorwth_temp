import 'package:udemy_x_ho_growth/utilities/package_export.dart';

@immutable
sealed class EnrollFreeCourseEvent {}

final class EnrollFreeCourseLoadEvent extends EnrollFreeCourseEvent {
  final String courseId;
  final String countryId;
  final String stateId;

  EnrollFreeCourseLoadEvent(
      {required this.courseId, required this.countryId, required this.stateId});
}
