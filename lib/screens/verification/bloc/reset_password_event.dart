import 'package:udemy_x_ho_growth/screens/verification/bloc/reset_password_bloc.dart';

class ResetPasswordRequested extends ResetPasswordEvent {
  final String resetKey;
  final String newPassword;
  final String confirmNewPassword;

  ResetPasswordRequested({
    required this.resetKey,
    required this.newPassword,
    required this.confirmNewPassword,
  });

  @override
  List<Object> get props => [resetKey, newPassword, confirmNewPassword];
}

class ResetPasswordEvent {}
