class ChangePasswordModel {
  final String message;
  final String newChangePassword;

  ChangePasswordModel({
    required this.message,
    required this.newChangePassword,
  });

  factory ChangePasswordModel.fromJson(Map<String, dynamic> json) {
    return ChangePasswordModel(
      message: _parseString(json["message"]),
      newChangePassword: _parseString(json[" newChangePassword"]),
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
