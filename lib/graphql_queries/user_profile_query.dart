class UserProfileQuery {
  static String getUserProfileQuery() {
    return """
      query{
        getMe {
          id
          username
          firstName
          lastName
          email
          createdAt
          updatedAt
          isVerified
          isMobileNumberVerified
          userProfile {
            id
            userId
            countryId
            gender
            mobileNo
            imageUrl
            linkedinUrl
            twitterUrl
            instagramUrl
            country{
              countryName
            }
            dob
          }
          userAddress {
            address
            city
            state
            zipCode
          }
        }
      }
    """;
  }
}
