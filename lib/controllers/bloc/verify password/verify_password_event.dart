import 'package:udemy_x_ho_growth/utilities/package_export.dart';

@immutable
sealed class VerifyPasswordEvent {}

final class VerifyForgotPassData extends VerifyPasswordEvent {
  final String newPassword;
  final String confirmPassword;
  final String otpText;

  VerifyForgotPassData({
    required this.newPassword,
    required this.confirmPassword,
    required this.otpText,
  });
}
