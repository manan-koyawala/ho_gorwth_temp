class ForgetPasswordQuery {
  static String getForgetPasswordQuery(String email) {
    return '''
    mutation {
      resetPasswordToken(forgotPasswordInput: { email: "$email", type: APP })
    }
    ''';
  }
}
