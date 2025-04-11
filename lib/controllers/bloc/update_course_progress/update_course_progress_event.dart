import 'package:udemy_x_ho_growth/utilities/package_export.dart';

@immutable
sealed class UpdateCourseProgressEvent {}

final class UpdateCourseProgressLoadEvent extends UpdateCourseProgressEvent {
  final String courseId;
  final String sectionId;
  final String lessonId;

  UpdateCourseProgressLoadEvent({
    required this.courseId,
    required this.sectionId,
    required this.lessonId,
  });
}
