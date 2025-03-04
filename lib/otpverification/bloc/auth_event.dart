import 'package:equatable/equatable.dart';

abstract class AuthEvent extends Equatable {
  @override
  List<Object> get props => [];
}

class VerifyOtpEvent extends AuthEvent {
  final String otp;
  VerifyOtpEvent({required this.otp});

  @override
  List<Object> get props => [otp];
}
