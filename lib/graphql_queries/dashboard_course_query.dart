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
