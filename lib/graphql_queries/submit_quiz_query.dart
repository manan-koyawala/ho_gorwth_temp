import 'package:udemy_x_ho_growth/models/submit_quiz_model.dart';
import 'package:udemy_x_ho_growth/utilities/PackageConstants.dart';

class SubmitQuizQuery {
  static String getSubmitQuizQuery(
      SubmitQuizModel model,
      List<SubmitQuizQuestionAnswer> questionAnswers,
      bool isQuizSubmit,
      bool isStart) {
    String questionAnswersJson = questionAnswers
        .map((q) => q.toMap(isMultiple: q.hasMultipleAnswers))
        .toList()
        .toString();
    printDebug(">>> format ${questionAnswersJson}");
    // printDebug(">>> isStart $isStart isSubmit $isQuizSubmit");
    // printDebug(
    //     ">>> courseid ${model.courseId} sectionid ${model.sectionId} lessonid ${model.lessonId} quizid ${model.quizId}");
    return """
    mutation {
      submitQuiz(
        userQuizResultInputType: {
          courseId: "${model.courseId}"
          sectionId: "${model.sectionId}"
          lessonId: "${model.lessonId}"
          quizId: "${model.quizId}"
          questionAnswer: $questionAnswersJson,
          isSubmit: $isQuizSubmit
          is_start: $isStart
        }
      ) {
      isSuccess
      endTime
      }
    }

    """;
  }
}
