class CourseDetailsQuery {
  static String getCourseDetailQuery(String course_id) {
    return """
    query {
      getPublicCourseById(id: "$course_id") {
        id
        name
        slug
        shortDescription
        description
        sortOrder
        status
        images {
          original
        }
        amount
        sellPrice
        startDatetime
        endDatetime
        totalSeat
        costType
        address
        hasCertificate
        hasQuiz
        requirements
        courseLevel {
          id
          name
          slug
        }
        courseModeId
        courseMode {
          id
          name
        }
        courseTypeId
        courseType {
          id
          name
          slug
        }
        courseLanguages {
          id
          name
          shortCode
          slug
          status
        }
        mentors {
          mentor{
            fullName
            email
            userProfile{
              description
              gender
              imageUrl
              userId
            }
          }
        }
        objectives {
          objective
        }
        courseSkills {
          id
          name
          slug
          status
          createdAt
          updatedAt
          createdById
          updatedById
        }
        totalUserRatings
        averageStarCount
        completed
        enrollmentStatus
        previewVideo
        relatedCoursesUId
        eligiblePercentageForCertificate
        courseEnrollmentCount
        ratingCounts
        InCart
        progressPercentage
        highlights{
          highlightText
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
          }
        }
      }
    }
    """;
  }
}
