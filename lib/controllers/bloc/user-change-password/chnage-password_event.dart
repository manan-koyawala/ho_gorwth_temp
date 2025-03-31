import 'package:udemy_x_ho_growth/utilities/package_export.dart';

@immutable
sealed class ChangePasswordEvent {}

/// Event to handle user password change using OTP
final class SubmitChangePasswordData extends ChangePasswordEvent {
  final String otp;
  final String newPassword;
  final String confirmNewPassword;

  SubmitChangePasswordData({
    required this.otp,
    required this.newPassword,
    required this.confirmNewPassword,
  });
}
