class SignInSocialAccountQuery {
  static String socialLoginQuery(
      String emailId, String userFullName, String signInType) {
    return '''
    mutation {
      studentSignInWithSocialAccount(
        studentSignInWithSocialAccountInput: {
          email: "$emailId"
          name: "$userFullName"
          signinType: $signInType
        }
      ) {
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
    ''';
  }
}
