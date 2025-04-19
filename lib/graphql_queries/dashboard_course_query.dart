class DashboardCourseQuery {
  static String getDashboardCourseQuery() {
    return """
  
    query {
      getPublicCourses(where: {}, paginate: {}) {
        records {
          id
          name
          amount
          sellPrice
          costType
          courseLevel {
            name
            slug
          }
          courseType{
            name
            slug
          }
          courseMode{
            name
          }
          images{
            original
          }
        }
      }
}
      """;
  }
}
