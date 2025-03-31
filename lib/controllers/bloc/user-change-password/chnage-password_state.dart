import 'package:udemy_x_ho_growth/models/change_password_model.dart';
import 'package:udemy_x_ho_growth/utilities/package_export.dart';

@immutable
sealed class ChangePasswordState {}

/// Initial state before any action is taken
final class ChangePasswordInitialState extends ChangePasswordState {}

/// State while changing the password (loading indicator)
final class ChangePasswordLoadingState extends ChangePasswordState {}

/// State when password change is successful
final class ChangePasswordSuccessState extends ChangePasswordState {
  final ChangePasswordModel changePasswordModel;

  ChangePasswordSuccessState({required this.changePasswordModel});
}

/// State when password change fails
final class ChangePasswordErrorState extends ChangePasswordState {
  final String errorMessage;

  ChangePasswordErrorState({required this.errorMessage});
}
