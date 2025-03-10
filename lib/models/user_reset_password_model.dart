// import 'dart:convert';

// // Function to parse JSON into UserResetPasswordModel
// UserResetPasswordModel userResetPasswordModelFromJson(String str) =>
//     UserResetPasswordModel.fromJson(json.decode(str));

// // Function to convert UserResetPasswordModel to JSON string
// String userResetPasswordModelToJson(UserResetPasswordModel data) =>
//     json.encode(data.toJson());

// // UserResetPasswordModel class
// class UserResetPasswordModel {
//   final ResetPasswordData? resetForgotPasswordPublic;

//   UserResetPasswordModel({
//     required this.resetForgotPasswordPublic,
//   });

//   // Factory constructor to create an instance from JSON
//   factory UserResetPasswordModel.fromJson(Map<String, dynamic> json) {
//     return UserResetPasswordModel(
//       resetForgotPasswordPublic: json["resetForgotPasswordPublic"] != null
//           ? ResetPasswordData.fromJson(json["resetForgotPasswordPublic"])
//           : null,
//     );
//   }

//   // Convert instance to JSON
//   Map<String, dynamic> toJson() => {
//         "resetForgotPasswordPublic":
//             resetForgotPasswordPublic?.toJson(), // Corrected reference
//       };
// }

// // ResetPasswordData class
// class ResetPasswordData {
//   final String resetForgotPasswordToken; // Assuming it's a token (String)

//   ResetPasswordData({
//     required this.resetForgotPasswordToken,
//   });

//   // Factory constructor to create an instance from JSON
//   factory ResetPasswordData.fromJson(Map<String, dynamic> json) {
//     return ResetPasswordData(
//       resetForgotPasswordToken: json["resetForgotPassword"] ?? "",
//     );
//   }

//   // Convert instance to JSON
//   Map<String, dynamic> toJson() => {
//         "resetForgotPassword": resetForgotPasswordToken,
//       };
// }

// class UserResetPasswordModel {
//   final ResetPasswordData? resetPasswordData;

//   static String? resetPasswordToken;

//   UserResetPasswordModel({required this.resetPasswordData});

//   factory UserResetPasswordModel.fromJson(Map<String, dynamic> json) {
//     // ✅ Ensure "resetForgotPasswordPublic" exists and is a valid Map
//     if (json["resetForgotPasswordPublic"] == null ||
//         json["resetForgotPasswordPublic"] is bool) {
//       return UserResetPasswordModel(resetPasswordData: null);
//     }

//     return UserResetPasswordModel(
//       resetPasswordData:
//           ResetPasswordData.fromJson(json["resetForgotPasswordPublic"]),
//     );
//   }

//   ResetPasswordData? get resetForgotPasswordPublic => resetPasswordData;

//   String? get temToken => null;

//   Map<String, dynamic> toJson() => {
//         "resetForgotPasswordPublic": resetPasswordData?.toJson(),
//       };
// }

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
