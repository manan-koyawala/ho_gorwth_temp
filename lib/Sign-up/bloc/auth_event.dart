import 'package:equatable/equatable.dart';

abstract class AuthEvent extends Equatable {
  @override
  List<Object> get props => [];
}

class SignUpEvent extends AuthEvent {
  final String name, email, mobileNo, password, confirmPassword;

  SignUpEvent({
    required this.name,
    required this.email,
    required this.mobileNo,
    required this.password,
    required this.confirmPassword,
  });

  @override
  List<Object> get props => [name, email, mobileNo, password, confirmPassword];
}
