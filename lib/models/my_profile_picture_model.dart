class MyProfilePictureModel {
  final String message;
  final String updateImage;

  MyProfilePictureModel({
    required this.message,
    required this.updateImage,
  });

  factory MyProfilePictureModel.fromJson(Map<String, dynamic> json) {
    return MyProfilePictureModel(
      message: _parseString(json["message"]),
      updateImage: _parseString(json["UpdateImage"]),
    );
  }

  get profilePictureUrl => null;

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
