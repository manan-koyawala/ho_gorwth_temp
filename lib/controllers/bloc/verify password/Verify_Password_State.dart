import 'package:udemy_x_ho_growth/models/Forgot_Verify_Password_Model.dart';
import 'package:udemy_x_ho_growth/utilities/package_export.dart';

@immutable
sealed class VerifyPasswordState {}

final class VerifyPasswordInitialState extends VerifyPasswordState {}

final class VerifyPasswordLoadingState extends VerifyPasswordState {}

final class VerifyPasswordSuccessState extends VerifyPasswordState {
  final ForgotVerifyPasswordModel forgotVerifyPasswordModel;

  VerifyPasswordSuccessState({required this.forgotVerifyPasswordModel});
}

final class VerifyPasswordErrorState extends VerifyPasswordState {
  final String errorMessage;

  VerifyPasswordErrorState({required this.errorMessage});
}
