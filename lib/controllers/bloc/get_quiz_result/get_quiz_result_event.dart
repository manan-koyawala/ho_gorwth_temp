import 'package:udemy_x_ho_growth/utilities/package_export.dart';

@immutable
sealed class GetQuizResultEvent {}

final class GetQuizResultLoadEvent extends GetQuizResultEvent {
  final String courseId;
  final String sectionId;
  final String lessonId;
  final String quizId;

  GetQuizResultLoadEvent({
    required this.courseId,
    required this.sectionId,
    required this.lessonId,
    required this.quizId,
  });
}
