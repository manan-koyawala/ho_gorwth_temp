class ChangePasswordQuery {
  static String setChangePasswordQuery(
      String otpText, String newPassword, String confirmPassword) {
    return '''
     mutation {
  newChangePassword(
    newChangePasswordInput: {
      otp: "$otpText"
      newPassword: "$newPassword"
      confirmNewPassword: "$confirmPassword"
    }
       )
      }
    ''';
  }
}
