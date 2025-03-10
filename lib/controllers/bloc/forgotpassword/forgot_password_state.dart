import 'package:udemy_x_ho_growth/models/forgot_password_model.dart';
import 'package:udemy_x_ho_growth/utilities/package_export.dart';

@immutable
sealed class ForgetPasswordState {}

final class ForgetPasswordInitialState extends ForgetPasswordState {}

final class ForgetPasswordLoadingState extends ForgetPasswordState {}

final class ForgetPasswordSuccessState extends ForgetPasswordState {
  final ForgetPasswordModel forgetPasswordModel;

  ForgetPasswordSuccessState({required this.forgetPasswordModel});
}

final class ForgetPasswordErrorState extends ForgetPasswordState {
  final String errorMessage;

  ForgetPasswordErrorState({required this.errorMessage});
}
