class SubmitQuizModel {
  final String courseId;
  final String sectionId;
  final String lessonId;
  final String quizId;
  final List<SubmitQuizQuestionAnswer> questionAnswer;

  SubmitQuizModel({
    required this.courseId,
    required this.sectionId,
    required this.lessonId,
    required this.quizId,
    required this.questionAnswer,
  });

  factory SubmitQuizModel.fromJson(Map<String, dynamic> json) {
    return SubmitQuizModel(
      courseId: json['courseId'],
      sectionId: json['sectionId'],
      lessonId: json['lessonId'],
      quizId: json['quizId'],
      questionAnswer: (json['questionAnswer'] as List)
          .map((e) => SubmitQuizQuestionAnswer.fromJson(e))
          .toList(),
    );
  }

  // Map<String, dynamic> toMap() {
  //   return {
  //     "courseId": courseId,
  //     "sectionId": sectionId,
  //     "lessonId": lessonId,
  //     "quizId": quizId,
  //     "questionAnswer": questionAnswer.map((q) => q.toMap()).toList(),
  //     "isSubmit": false,
  //   };
  // }
}

class SubmitQuizQuestionAnswer {
  final String questionId;
  final List<String> answers;
  final String correctAnswer;
  final String correctMultipleAnswer;
  final String mark;
  final bool hasMultipleAnswers;

  SubmitQuizQuestionAnswer(
      {required this.questionId,
      required this.hasMultipleAnswers,
      required this.correctMultipleAnswer,
      required this.answers,
      required this.correctAnswer,
      required this.mark});

  factory SubmitQuizQuestionAnswer.fromJson(Map<String, dynamic> json) {
    return SubmitQuizQuestionAnswer(
      hasMultipleAnswers: json['hasMultipleAnswers'],
      questionId: json['questionId'],
      answers: List<String>.from(json['answers']),
      correctAnswer: json['correctAnswer'],
      correctMultipleAnswer: json['correctMultipleAnswer'],
      mark: json['mark'],
    );
  }

  Map<String, dynamic> toMap({required bool isMultiple}) {
    final map = {
      "questionId": questionId,
      "answer": answers, // This will be formatted correctly

      "mark": mark,
    };

    if (isMultiple) {
      final firstCorrect = correctMultipleAnswer
          .split(',')
          .map((e) => e.trim().replaceAll('"', ''))
          .first;
      map["correctAnswer"] = '"${firstCorrect.replaceAll("[", "")}"';
    } else {
      map["correctAnswer"] = correctAnswer;
    }
    return map;
  }
}

class SubmitQuizAnswersList {
  final int index;
  final List<String> answers;

  SubmitQuizAnswersList({required this.index, required this.answers});
}
