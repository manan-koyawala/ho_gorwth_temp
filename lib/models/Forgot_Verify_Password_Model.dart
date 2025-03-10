import 'dart:convert';

class ForgotVerifyPasswordModel {
  final bool? resetForgotPassword;

  ForgotVerifyPasswordModel({
    required this.resetForgotPassword,
  });

  factory ForgotVerifyPasswordModel.fromJson(Map<String, dynamic> json) {
    return ForgotVerifyPasswordModel(
        resetForgotPassword: json["resetForgotPasswordPublic"] == null
            ? null
            : json["resetForgotPasswordPublic"]);
  }
}

// class ResetForgotPassword {
//   final bool success;
//   final String message;

//   ResetForgotPassword({
//     required this.success,
//     required this.message,
//   });

//   factory ResetForgotPassword.fromJson(Map<String, dynamic> json) {
//     return ResetForgotPassword(
//       success: json["success"] ?? false,
//       message: json["message"] ?? "",
//     );
//   }

//   Map<String, dynamic> toJson() => {
//         "success": success,
//         "message": message,
//       };
// }
