import 'package:intl/intl.dart';

class GetQuizResultModel {
  final GetQuizResultDetailsModel details;

  GetQuizResultModel({required this.details});

  factory GetQuizResultModel.fromJson(Map<String, dynamic> json) {
    return GetQuizResultModel(
        details: GetQuizResultDetailsModel.fromJson(json["getQuizResult"]));
  }
}

class GetQuizResultDetailsModel {
  final String courseId;
  final String id;
  final bool isSubmit;
  final String lessonId;
  final String quizSubmitTime;
  final List<GetQuizQuestionAnswer> questionAnswer;

  GetQuizResultDetailsModel({
    required this.courseId,
    required this.id,
    required this.isSubmit,
    required this.lessonId,
    required this.quizSubmitTime,
    required this.questionAnswer,
  });

  factory GetQuizResultDetailsModel.fromJson(Map<String, dynamic> json) {
    return GetQuizResultDetailsModel(
      id: json['id'] ?? "",
      courseId: json['courseId'] ?? "nothing",
      isSubmit: json['isSubmit'] ?? false,
      lessonId: json['lessonId'] ?? "nothing",
      quizSubmitTime: json['quizSubmitTime'] != null
          ? DateFormat("dd MMMM yyyy").format(
              DateTime.parse("2025-04-08T11:46:58.000Z").add(Duration(days: 1)))
          : "Invalid submit time",
      questionAnswer: json['questionAnswer'] != null
          ? (json['questionAnswer'] as List)
              .map((e) => GetQuizQuestionAnswer.fromJson(e))
              .toList()
          : [],
    );
  }
}

class GetQuizQuestionAnswer {
  final String questionId;
  final List<String> answers;
  final List<String> correctAnswer;
  final String mark;

  GetQuizQuestionAnswer(
      {required this.questionId,
      required this.answers,
      required this.correctAnswer,
      required this.mark});

  factory GetQuizQuestionAnswer.fromJson(Map<String, dynamic> json) {
    return GetQuizQuestionAnswer(
      questionId: json['questionId'],
      answers: List<String>.from(json['answer']),
      correctAnswer: List<String>.from(json['correctAnswer']),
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
