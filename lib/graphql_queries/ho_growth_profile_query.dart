// class HoGrowthProfileQuery {
//   static String getProfielQuery() {
//     return '''query{
//   getMe {

//     id
//     username
//     firstName
//     lastName
//     email
//     createdAt
//     updatedAt
//     isVerified
//     isMobileNumberVerified
//     userProfile {
//       id
//       userId
//       countryId
//       gender
//       mobileNo
//       imageUrl
//       linkedinUrl
//       twitterUrl
//       instagramUrl
//       country{
//         countryName
//       }
//       dob
//     }
//     userAddress {
//       address
//       city
//       state
//       zipCode
//     }
//   }
// }''';
//   }
// }

class HoGrowthProfileQuery {
  static String updateProfileMutation() {
    return """
      mutation NewUpdateStudentProfile(\$input: NewupdateStudentProfileInput!) {
        NewUpdateStudentProfile(NewupdateStudentProfileInput: \$input) {
          email
          name
          gender
          dob
          mobileNo
          mobileNoStdCode
          countryId
          stateId
          cityId
          pincode
        }
      }
    """;
  }
}
