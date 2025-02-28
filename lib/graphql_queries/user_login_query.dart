class UserLoginQuery {
  static String getUserLoginQuery(String email, String password) {
    return """
      mutation {
        loginUser(loginUserInput: {
          email : "$email",
          password : "$password"
        }) {
          access_token
          user {
            id
            username
            firstName
            lastName
            email
            isVerified
            isMobileNumberVerified
          }
          message
        }
      }
    """;
  }
}
