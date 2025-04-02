class MyCourseDetailsQuery {
  static String getMyLearningDetailsQuery(String courseId) {
    return """
    {
  getStudentCourses(where: {
 course_id: { eq: "$courseId" }
  }, paginate: {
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
        hasCertificate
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
         sections{
          completed
          name
          id
          introduction
          sortNumber
          lessons{
            description
            duration
            id
            introduction
            name
            type
            sortNumber
            completed
            contentUrl
            isLock
            meetingUrl
            quiz{
              duration
              hasTimeLimit
              id
              questions{
                answers
                duration
                hasMultipleAnswers
                quizId
                questionImages
                question
                questionOrder
                mark
                id
                options{
                  optionImage
                  optionText
                }
              }
              reattemptLimit
              status
              title
              totalMarks
              type
            }
          }
        }
      }
    }
  }
}
    """;
  }
}
