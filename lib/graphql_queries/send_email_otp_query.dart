class SendEmailOtpQuery {
  static String getSendEmailOtpQuery(String email) {
    return '''
   mutation {
         sendEmailOtp
    }
    ''';
  }
}
