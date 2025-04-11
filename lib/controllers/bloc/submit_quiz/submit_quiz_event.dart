import 'package:udemy_x_ho_growth/models/submit_quiz_model.dart';
import 'package:udemy_x_ho_growth/utilities/package_export.dart';

@immutable
sealed class SubmitQuizEvent {}

final class SubmitQuizLoadEvent extends SubmitQuizEvent {
  final SubmitQuizModel submitQuizModel;
  final List<SubmitQuizQuestionAnswer> questionAnswers;
  final bool isQuizSubmit;
  final bool isStart;

  SubmitQuizLoadEvent(
      {required this.isStart,
      required this.submitQuizModel,
      required this.isQuizSubmit,
      required this.questionAnswers});
}
