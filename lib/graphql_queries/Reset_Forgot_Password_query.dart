class ResetForgotPasswordQuery {
  static String setResetForgotPasswordQuery(
      String otpText, String newPassword, String confirmPassword) {
    return '''
      mutation {
       resetForgotPasswordPublic(
         resetForgotPasswordInput: {
           resetPasswordKey: "$otpText"
           newPassword: "$newPassword"
           confirmNewPassword: "$confirmPassword"
         }
       )
      }
    ''';
  }
}
