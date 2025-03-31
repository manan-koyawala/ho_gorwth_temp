class SendEmailOtpModel {
  final String message;
  final String? sendEmailOtp;

  SendEmailOtpModel({
    required this.message,
    this.sendEmailOtp,
  });

  factory SendEmailOtpModel.fromJson(Map<String, dynamic> json) {
    return SendEmailOtpModel(
      message: _parseString(json["message"]), // Safely parse the message
      sendEmailOtp:
          _parseString(json["sendEmailOtp"]), // Safely parse OTP token
    );
  }

  // Method to safely parse values as String
  static String _parseString(dynamic value) {
    if (value == null) {
      return ""; // Return an empty string if value is null
    } else if (value is String) {
      return value; // If it's already a string, return it
    } else if (value is bool) {
      return value ? "true" : "false"; // Convert bool to string
    } else {
      return value.toString(); // Convert other types to string
    }
  }
}
