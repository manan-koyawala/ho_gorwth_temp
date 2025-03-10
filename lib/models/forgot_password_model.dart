class ForgetPasswordModel {
  final String message;
  final String? resetPasswordToken;

  ForgetPasswordModel({
    required this.message,
    this.resetPasswordToken,
  });

  factory ForgetPasswordModel.fromJson(Map<String, dynamic> json) {
    return ForgetPasswordModel(
      message: _parseString(json["message"]), // Safely parse the message
      resetPasswordToken: _parseString(
          json["resetPasswordToken"]), // Safely parse resetPasswordToken
    );
  }

// Method to safely parse values as String
  static String _parseString(dynamic value) {
    if (value == null) {
      return ""; // Return an empty string if value is null
    } else if (value is String) {
      return value; // If it's already a string, return it
    } else if (value is bool) {
      return value
          ? "true"
          : "false"; // Convert bool to a string ("true" or "false")
    } else {
      return value.toString(); // For other types, convert to string
    }
  }
}

class ResetForgotPasswordModel {
  final String message;

  ResetForgotPasswordModel({required this.message});

  factory ResetForgotPasswordModel.fromJson(Map<String, dynamic> json) {
    return ResetForgotPasswordModel(
      message: _parseString(json["message"]),
    );
  }

  static String _parseString(dynamic value) {
    if (value == null) {
      return "";
    } else if (value is String) {
      return value;
    } else if (value is bool) {
      return value ? "true" : "false";
    } else {
      return value.toString();
    }
  }
}
