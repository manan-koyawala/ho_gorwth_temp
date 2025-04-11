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

  Map<String, dynamic> toMap() {
    return {
      "courseId": courseId,
      "sectionId": sectionId,
      "lessonId": lessonId,
      "quizId": quizId,
      "questionAnswer": questionAnswer.map((q) => q.toMap()).toList(),
      "isSubmit": false,
    };
  }
}

class SubmitQuizQuestionAnswer {
  final String questionId;
  final List<String> answers;
  final String correctAnswer;
  final String mark;

  SubmitQuizQuestionAnswer(
      {required this.questionId,
      required this.answers,
      required this.correctAnswer,
      required this.mark});

  factory SubmitQuizQuestionAnswer.fromJson(Map<String, dynamic> json) {
    return SubmitQuizQuestionAnswer(
      questionId: json['questionId'],
      answers: List<String>.from(json['answers']),
      correctAnswer: json['correctAnswer'],
      mark: json['mark'],
    );
  }

  Map<String, dynamic> toMap() {
    return {
      "questionId": questionId,
      "answer": answers, // This will be formatted correctly
      "correctAnswer": correctAnswer,
      "mark": mark,
    };
  }
}

class SubmitQuizAnswersList {
  final int index;
  final List<String> answers;

  SubmitQuizAnswersList({required this.index, required this.answers});
}
