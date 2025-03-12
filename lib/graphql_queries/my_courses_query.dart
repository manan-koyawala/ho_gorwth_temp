class MyCoursesQuery {
  static String getMyCoursesQuery() {
    return """
  
    query {
      getStudentCourses(where: {}, paginate: {
        page:0,
        per_page:0
      }) {
        records {
          id
          userId
          courseId
          status
          startDatetime
          endDatetime
          orderId
          createdAt
          updatedAt
          deletedAt
          certificateId
          completedDatetime
          allow_certificate_download
           course{
            name
            progressPercentage
             images{
              original
            }
            mentors{
              mentor{
                fullName
              }
            }
          }
        }
        pagination {
          totalRecords
          currentPage
        }
      }
    }
      """;
  }
}
