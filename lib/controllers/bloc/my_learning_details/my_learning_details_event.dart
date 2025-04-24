import 'package:udemy_x_ho_growth/utilities/package_export.dart';

@immutable
sealed class MyCourseDetailsEvent {}

final class MyCourseDetailsLoadEvent extends MyCourseDetailsEvent {
  final String course_id;
  final bool callingAfterQuizResult;

  MyCourseDetailsLoadEvent(
      {required this.course_id, required this.callingAfterQuizResult});
}
