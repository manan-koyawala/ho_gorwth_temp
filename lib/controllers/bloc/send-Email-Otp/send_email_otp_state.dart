import 'package:udemy_x_ho_growth/models/send_email_otp_model.dart';
import 'package:udemy_x_ho_growth/utilities/package_export.dart';

@immutable
sealed class SendEmailOtpState {}

final class SendEmailOtpInitialState extends SendEmailOtpState {}

final class SendEmailOtpLoadingState extends SendEmailOtpState {}

final class SendEmailOtpSuccessState extends SendEmailOtpState {
  final SendEmailOtpModel sendEmailOtpModel;

  SendEmailOtpSuccessState({required this.sendEmailOtpModel});
}

final class SendEmailOtpErrorState extends SendEmailOtpState {
  final String errorMessage;

  SendEmailOtpErrorState({required this.errorMessage});
}
