import 'package:udemy_x_ho_growth/utilities/package_export.dart';

@immutable
sealed class UserSignupEvent {}

final class UserSignupSubmitEvent extends UserSignupEvent {
  final String name;
  final String email;
  final String mobileNo;
  final String password;
  final String confirmPassword;

  UserSignupSubmitEvent({
    required this.name,
    required this.email,
    required this.mobileNo,
    required this.password,
    required this.confirmPassword,
  });
}
