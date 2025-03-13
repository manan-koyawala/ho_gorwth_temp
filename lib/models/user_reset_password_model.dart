class ResetForgotPasswordModel {
  final String message;
  final String resetForgotPasswordPublic;

  ResetForgotPasswordModel(
      {required this.message, required this.resetForgotPasswordPublic});

  factory ResetForgotPasswordModel.fromJson(Map<String, dynamic> json) {
    return ResetForgotPasswordModel(
      message: _parseString(json["message"]),
      resetForgotPasswordPublic:
          _parseString(json["resetForgotPasswordPublic"]),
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
