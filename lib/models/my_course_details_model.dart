import 'package:udemy_x_ho_growth/models/course_details_model.dart';

class MyCourseDetailsModel {
  final List<MyCourseDetailsRecords> getStudentCourses;

  MyCourseDetailsModel({required this.getStudentCourses});

  factory MyCourseDetailsModel.fromJson(Map<String, dynamic> json) {
    return MyCourseDetailsModel(
      getStudentCourses: json["getStudentCourses"] == null
          ? []
          : List<MyCourseDetailsRecords>.from(json["getStudentCourses"]
                  ["records"]
              .map((x) => MyCourseDetailsRecords.fromJson(x))),
    );
  }
}

class MyCourseDetailsRecords {
  final String id;
  final String userId;
  final String courseId;
  final String status;
  final String orderId;
  final String? certificateId;
  final bool allowCertificateDownload;
  final MyCourseDetailsOtherDetails courseDetails;

  MyCourseDetailsRecords({
    required this.courseDetails,
    required this.id,
    required this.userId,
    required this.courseId,
    required this.status,
    required this.orderId,
    this.certificateId,
    required this.allowCertificateDownload,
  });

  factory MyCourseDetailsRecords.fromJson(Map<String, dynamic> json) {
    return MyCourseDetailsRecords(
      id: json["id"] ?? "",
      userId: json["userId"] ?? "",
      courseId: json["courseId"] ?? "",
      status: json["status"] ?? "",
      orderId: json["orderId"] ?? "",
      certificateId: json["certificateId"],
      allowCertificateDownload: json["allow_certificate_download"] ?? false,
      courseDetails: MyCourseDetailsOtherDetails.fromJson(json["course"]),
    );
  }
}

class MyCourseDetailsOtherDetails {
  final String name;
  final bool hasCertificate;
  final double eligibleMarksForCertificate;
  final double progressPercentage;
  final CourseType courseType;
  final List<Images> images;
  final String description;
  final List<Highlights> highlights;
  final List<CourseSkills> courseSkills;
  final List<MyCourseDetailsSection> sections;

  MyCourseDetailsOtherDetails({
    required this.description,
    required this.highlights,
    required this.courseSkills,
    required this.courseType,
    required this.hasCertificate,
    required this.sections,
    required this.name,
    required this.progressPercentage,
    required this.images,
    required this.eligibleMarksForCertificate,
  });

  factory MyCourseDetailsOtherDetails.fromJson(Map<String, dynamic> json) {
    var imagesList = json['images'] as List;
    var sectionsList = json['sections'] as List;
    var highlightsList = json['highlights'] as List;
    var courseSkillList = json['courseSkills'] as List;

    List<Images> images =
        imagesList.map((imageJson) => Images.fromJson(imageJson)).toList();

    List<MyCourseDetailsSection> sections = sectionsList
        .map((imageJson) => MyCourseDetailsSection.fromJson(imageJson))
        .toList();
    List<CourseSkills> courseSkillssList =
        courseSkillList.map((skill) => CourseSkills.fromJson(skill)).toList();
    List<Highlights> highlightssList = highlightsList
        .map((highlight) => Highlights.fromJson(highlight))
        .toList();
    return MyCourseDetailsOtherDetails(
      name: json["name"] ?? "",
      eligibleMarksForCertificate:
          json["eligiblePercentageForCertificate"] == null
              ? 0.0
              : json["eligiblePercentageForCertificate"].toDouble(),
      progressPercentage: (json["progressPercentage"] ?? 0.0).toDouble(),
      images: images,
      hasCertificate: json["hasCertificate"] ?? false,
      sections: sections,
      courseType: CourseType.fromJson(json["courseType"]),
      courseSkills: courseSkillssList,
      highlights: highlightssList,
      description: json["description"] ?? "",
    );
  }
}

class MyCourseDetailsSection {
  final bool completed;
  final String name;
  final String id;
  final String introduction;
  final String sortNumber;
  final List<MyCourseDetailsLesson> lessons;

  MyCourseDetailsSection({
    required this.completed,
    required this.name,
    required this.id,
    required this.introduction,
    required this.sortNumber,
    required this.lessons,
  });

  factory MyCourseDetailsSection.fromJson(Map<String, dynamic> json) {
    var lessonsList = json["lessons"] as List;
    List<MyCourseDetailsLesson> myDetailsLessons = lessonsList
        .map((lesson) => MyCourseDetailsLesson.fromJson(lesson))
        .toList();

    return MyCourseDetailsSection(
      id: json["id"] ?? "",
      introduction: json["introduction"] ?? "",
      name: json["name"] ?? "",
      sortNumber: json["sortNumber"] ?? "",
      completed: json["completed"] ?? false,
      lessons: myDetailsLessons,
    );
  }

  Map<String, dynamic> toJson() => {
        "id": id,
        "introduction": introduction,
        "name": name,
        "sortNumber": sortNumber,
      };

  MyCourseDetailsSection copyWith({
    bool? completed,
    String? name,
    String? id,
    String? introduction,
    String? sortNumber,
    List<MyCourseDetailsLesson>? lessons,
  }) {
    return MyCourseDetailsSection(
      completed: completed ?? this.completed,
      name: name ?? this.name,
      id: id ?? this.id,
      introduction: introduction ?? this.introduction,
      sortNumber: sortNumber ?? this.sortNumber,
      lessons: lessons ?? this.lessons,
    );
  }
}

class MyCourseDetailsLesson {
  final String sectionId;
  final String description;
  final double duration;
  final String id;
  final String introduction;
  final String name;
  final String type;
  final String sortNumber;
  final bool completed;
  final String contentUrl;
  final bool isLock;
  final String meetingUrl;
  final MyCourseDetailsQuiz? quiz;

  MyCourseDetailsLesson({
    required this.completed,
    required this.contentUrl,
    required this.isLock,
    required this.meetingUrl,
    required this.description,
    required this.duration,
    required this.id,
    required this.introduction,
    required this.name,
    required this.type,
    required this.sortNumber,
    required this.quiz,
    required this.sectionId,
  });

  factory MyCourseDetailsLesson.fromJson(Map<String, dynamic> json) {
    return MyCourseDetailsLesson(
      sectionId: json["sectionId"] ?? "",
      description: json["description"] ?? "",
      duration: json["duration"] == null ? 0.0 : json["duration"].toDouble(),
      id: json["id"] ?? "",
      introduction: json["introduction"] ?? "",
      name: json["name"] ?? "",
      type: json["type"] ?? "",
      sortNumber: json["sortNumber"].toString(),
      completed: json["completed"] ?? false,
      contentUrl: json["contentUrl"] ?? "",
      isLock: json["isLock"] ?? false,
      meetingUrl: json["meetingUrl"] ?? "",
      quiz: json["quiz"] != null
          ? MyCourseDetailsQuiz.fromJson(json["quiz"])
          : null,
    );
  }

  Map<String, dynamic> toJson() => {
        "description": description,
        "duration": duration,
        "id": id,
        "introduction": introduction,
        "name": name,
        "type": type,
        "sortNumber": sortNumber,
      };

  MyCourseDetailsLesson copyWith({
    bool? completed,
    String? contentUrl,
    bool? isLock,
    String? meetingUrl,
    String? description,
    double? duration,
    String? id,
    String? introduction,
    String? name,
    String? type,
    String? sortNumber,
    MyCourseDetailsQuiz? quiz,
    String? sectionId,
  }) {
    return MyCourseDetailsLesson(
      completed: completed ?? this.completed,
      contentUrl: contentUrl ?? this.contentUrl,
      isLock: isLock ?? this.isLock,
      meetingUrl: meetingUrl ?? this.meetingUrl,
      description: description ?? this.description,
      duration: duration ?? this.duration,
      id: id ?? this.id,
      introduction: introduction ?? this.introduction,
      name: name ?? this.name,
      type: type ?? this.type,
      sortNumber: sortNumber ?? this.sortNumber,
      quiz: quiz ?? this.quiz,
      sectionId: sectionId ?? this.sectionId,
    );
  }
}

class MyCourseDetailsQuiz {
  final int eligibleMarksForCertificate;
  final double duration;
  final bool hasTimeLimit;
  final String id;
  final int reattemptLimit;
  final String status;
  final String title;
  final double totalMarks;
  final String type;
  final List<MyCourseDetailsQuestions> questions;

  MyCourseDetailsQuiz({
    required this.eligibleMarksForCertificate,
    required this.duration,
    required this.hasTimeLimit,
    required this.id,
    required this.reattemptLimit,
    required this.status,
    required this.title,
    required this.totalMarks,
    required this.type,
    required this.questions,
  });

  factory MyCourseDetailsQuiz.fromJson(Map<String, dynamic> json) {
    var questionsList = json["questions"] as List;
    List<MyCourseDetailsQuestions> questions = questionsList
        .map((lesson) => MyCourseDetailsQuestions.fromJson(lesson))
        .toList();
    return MyCourseDetailsQuiz(
      eligibleMarksForCertificate: json["eligibleMarksForCertificate"] ?? 0,
      duration: json["duration"] == null ? 0.0 : json["duration"].toDouble(),
      hasTimeLimit: json["hasTimeLimit"] ?? false,
      id: json["id"] ?? "",
      reattemptLimit: json["reattemptLimit"] ?? 0,
      status: json["status"] ?? "",
      title: json["title"] ?? "",
      totalMarks: json["totalMarks"].toDouble() ?? 0.0,
      type: json["type"] ?? "",
      questions: questions,
    );
  }
}

class MyCourseDetailsQuestions {
  final List<String> answers;
  final double duration;
  final bool hasMultipleAnswers;
  final String quizId;
  final List<String> questionImages;
  final String question;
  final int questionOrder;
  final int mark;
  final String id;
  final String selectedAnswer;
  final List<MyCourseDetailsOptions> options;
  final List<String>? selectedMultipleAnswers;

  MyCourseDetailsQuestions(
      {required this.selectedMultipleAnswers,
      required this.answers,
      required this.selectedAnswer,
      required this.duration,
      required this.hasMultipleAnswers,
      required this.quizId,
      required this.questionImages,
      required this.question,
      required this.questionOrder,
      required this.mark,
      required this.id,
      required this.options});

  factory MyCourseDetailsQuestions.fromJson(Map<String, dynamic> json) {
    var optionsList = json["options"] as List;
    List<MyCourseDetailsOptions> optionssList = optionsList
        .map((lesson) => MyCourseDetailsOptions.fromJson(lesson))
        .toList();

    return MyCourseDetailsQuestions(
      selectedAnswer: "",
      answers: List<String>.from(json['answers']),
      duration: json["duration"] == null ? 0.0 : json["duration"].toDouble(),
      hasMultipleAnswers: json["hasMultipleAnswers"] ?? false,
      quizId: json["quizId"] ?? "",
      questionImages: List<String>.from(json['questionImages']),
      question: json["question"] ?? "",
      questionOrder: json["questionOrder"] ?? 0,
      mark: json["mark"] ?? 0,
      id: json["id"] ?? "",
      options: optionssList,
      selectedMultipleAnswers: [],
    );
  }

  MyCourseDetailsQuestions copyWith({
    List<String>? answers,
    double? duration,
    bool? hasMultipleAnswers,
    String? quizId,
    List<String>? questionImages,
    String? question,
    int? questionOrder,
    int? mark,
    String? id,
    List<MyCourseDetailsOptions>? options,
    String? selectedAnswer,
    List<String>? selectedMultipleAnswers,
  }) {
    return MyCourseDetailsQuestions(
      selectedMultipleAnswers:
          selectedMultipleAnswers ?? this.selectedMultipleAnswers,
      selectedAnswer: selectedAnswer ?? this.selectedAnswer,
      answers: answers ?? this.answers,
      duration: duration ?? this.duration,
      hasMultipleAnswers: hasMultipleAnswers ?? this.hasMultipleAnswers,
      quizId: quizId ?? this.quizId,
      questionImages: questionImages ?? this.questionImages,
      question: question ?? this.question,
      questionOrder: questionOrder ?? this.questionOrder,
      mark: mark ?? this.mark,
      id: id ?? this.id,
      options: options ?? this.options,
    );
  }
}

class MyCourseDetailsOptions {
  final String optionImage;
  final String optionText;

  MyCourseDetailsOptions({required this.optionImage, required this.optionText});

  factory MyCourseDetailsOptions.fromJson(Map<String, dynamic> json) {
    return MyCourseDetailsOptions(
      optionImage: json["optionImage"] ?? "",
      optionText: json["optionText"] ?? "",
    );
  }
}
