import 'package:udemy_x_ho_growth/utilities/package_export.dart';

@immutable
sealed class OtpVerificationEvent {}

final class OtpVerificationSubmitEvent extends OtpVerificationEvent {
  final String otp;

  OtpVerificationSubmitEvent({required this.otp});
}
