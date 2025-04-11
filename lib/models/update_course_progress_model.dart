class UpdateCourseProgressModel {
  final String upsertCourseProgress;

  UpdateCourseProgressModel({required this.upsertCourseProgress});

  factory UpdateCourseProgressModel.fromJson(Map<String, dynamic> json) {
    return UpdateCourseProgressModel(
        upsertCourseProgress: json["upsertCourseProgress"] ?? "false");
  }
}
