import 'package:udemy_x_ho_growth/utilities/package_export.dart';

@immutable
sealed class SendEmailOtpEvent {}

final class SendEmailOtpSubmitEvent extends SendEmailOtpEvent {
  final String email;

  SendEmailOtpSubmitEvent({required this.email});
}
