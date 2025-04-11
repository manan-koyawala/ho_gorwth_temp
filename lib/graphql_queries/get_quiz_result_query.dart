import 'package:udemy_x_ho_growth/utilities/PackageConstants.dart';

class GetQuizResultQuery {
  static String getGetQuizResultQuery(
      String courseId, String sectionId, String lessonId, String quizId) {
    printDebug(
        ">>> courseId $courseId sectionId $sectionId lessonId $lessonId quizId $quizId");
    return """
    query {
      getQuizResult(
        courseId: "$courseId"
        quizId: "$quizId"
        sectionId: "$sectionId"
        lessonId: "$lessonId"
      ){
        courseId
        id
        isSubmit
        lessonId
        questionAnswer{
          answer
          correctAnswer
          mark
          questionId
        }
        quizSubmitTime
        }
      }
    """;
  }
}
