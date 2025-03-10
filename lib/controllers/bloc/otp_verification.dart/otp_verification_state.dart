import 'package:udemy_x_ho_growth/models/otp_verification_model.dart';
import 'package:udemy_x_ho_growth/models/user_sign_up_model.dart';
import 'package:udemy_x_ho_growth/utilities/package_export.dart';

@immutable
sealed class OtpVerificationState {}

final class OtpVerificationInitialState extends OtpVerificationState {}

final class OtpVerificationLoadingState extends OtpVerificationState {}

final class OtpVerificationSuccessState extends OtpVerificationState {
  final UserSignupModel userSignupModel;

  OtpVerificationSuccessState(
      {required this.userSignupModel,
      required OtpVerificationModel otpVerificationModel});

  get otpVerificationModel => null;
}

final class OtpVerificationErrorState extends OtpVerificationState {
  final String errorMessage;

  OtpVerificationErrorState({required this.errorMessage});
}
