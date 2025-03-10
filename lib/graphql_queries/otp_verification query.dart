class OtpVerificationQuery {
  static String getOtpVerificationQuery(String otp) {
    return """
      mutation {
        newStudentverification(studentRegisterVerificationInput: { 
          otp: "$otp" 
        }) {
          access_token
          message
          is_success
          user {
            id
            username
            firstName
            lastName
            fullName
            email
            roleId
            userType
            resetPasswordKey
            createdAt
            updatedAt
            status
            isVerified
            isMobileNumberVerified
            signinType
          }
        }
      }
    """;
  }
}
