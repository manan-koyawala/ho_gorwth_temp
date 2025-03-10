class UserSignupQuery {
  static String getUserSignupQuery(String name, String email, String mobileNo,
      String password, String confirmPassword) {
    return """
      mutation {
        newStudentRegister(studentRegisterInput: { 
          email: "$email", 
          name: "$name", 
          mobileNo: "$mobileNo",
          password: "$password", 
          confirmPassword: "$confirmPassword" 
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
