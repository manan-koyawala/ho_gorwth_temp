class UpdateCourseProgressQuery {
  static String getUpdateCourseProgressQuery(
      String courseId, String sectionId, String lessonId) {
    return """
    mutation {
      upsertCourseProgress(
        upsertCourseProgressInput: {
          courseId: "$courseId"
          lessonId: "$lessonId"
          isLessonCompleted: true
          sectionId: "$sectionId"
        }
      )
    }
    """;
  }
}
