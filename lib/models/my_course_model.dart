import 'package:udemy_x_ho_growth/models/course_details_model.dart';

class MyCourseModel {
  final List<MyCourseRecords>? getStudentCourses;

  MyCourseModel({required this.getStudentCourses});

  factory MyCourseModel.fromJson(Map<String, dynamic> json) {
    return MyCourseModel(
      getStudentCourses: json["getStudentCourses"] == null
          ? []
          : List<MyCourseRecords>.from(json["getStudentCourses"]["records"]
              .map((x) => MyCourseRecords.fromJson(x))),
    );
  }
}

class MyCourseRecords {
  final String id;
  final String userId;
  final String courseId;
  final String status;
  final String orderId;
  final String? certificateId;
  final bool allowCertificateDownload;
  final MyCourseOtherDetails courseDetails;

  MyCourseRecords({
    required this.courseDetails,
    required this.id,
    required this.userId,
    required this.courseId,
    required this.status,
    required this.orderId,
    this.certificateId,
    required this.allowCertificateDownload,
  });

  factory MyCourseRecords.fromJson(Map<String, dynamic> json) {
    return MyCourseRecords(
      id: json["id"] ?? "",
      userId: json["userId"] ?? "",
      courseId: json["courseId"] ?? "",
      status: json["status"] ?? "",
      orderId: json["orderId"] ?? "",
      certificateId: json["certificateId"],
      allowCertificateDownload: json["allow_certificate_download"] ?? false,
      courseDetails: MyCourseOtherDetails.fromJson(json["course"]),
    );
  }
}

class MyCourseOtherDetails {
  final String name;
  final bool hasCertificate;
  final double progressPercentage;
  final List<MyCourseMentor> mentor;
  final List<Images> images;

  MyCourseOtherDetails({
    required this.hasCertificate,
    required this.name,
    required this.progressPercentage,
    required this.mentor,
    required this.images,
  });

  factory MyCourseOtherDetails.fromJson(Map<String, dynamic> json) {
    var mentorList = json['mentors'] as List;
    var imagesList = json['images'] as List;

    List<MyCourseMentor> mentors = mentorList
        .map((mentor) => MyCourseMentor.fromJson(mentor["mentor"]))
        .toList();
    List<Images> images =
        imagesList.map((imageJson) => Images.fromJson(imageJson)).toList();

    return MyCourseOtherDetails(
        name: json["name"] ?? "",
        mentor: mentors,
        progressPercentage: (json["progressPercentage"] ?? 0.0).toDouble(),
        images: images,
        hasCertificate: json["hasCertificate"] ?? false);
  }
}

class MyCourseMentor {
  final String fullName;

  MyCourseMentor({required this.fullName});

  factory MyCourseMentor.fromJson(Map<String, dynamic> json) {
    return MyCourseMentor(fullName: json["fullName"]);
  }
}
