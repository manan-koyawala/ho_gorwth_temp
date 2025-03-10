import 'package:udemy_x_ho_growth/models/user_sign_up_model.dart';
import 'package:udemy_x_ho_growth/utilities/package_export.dart';

@immutable
sealed class UserSignupState {}

final class UserSignupInitialState extends UserSignupState {}

final class UserSignupLoadingState extends UserSignupState {}

final class UserSignupSuccessState extends UserSignupState {
  final UserSignupModel userSignupModel;

  UserSignupSuccessState({required this.userSignupModel});
}

final class UserSignupErrorState extends UserSignupState {
  final String errorMessage;

  UserSignupErrorState({required this.errorMessage});
}
