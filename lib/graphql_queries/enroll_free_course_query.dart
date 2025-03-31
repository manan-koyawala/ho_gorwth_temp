class EnrollFreeCourseQuery {
  static String getEnrollFreeCourseQuery(
      String courseId, String countryId, String stateId) {
    return """
    mutation {
      enrollFreeCourse(createFreeCourseEnrollmentInput: { 
        courseId: "$courseId", 
        countryId: "$countryId",
        stateId: "$stateId" 
        })
    }
    """;
  }
}
