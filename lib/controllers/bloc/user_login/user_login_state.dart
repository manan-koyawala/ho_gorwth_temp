// import 'package:udemy_x_ho_growth/utilities/package_export.dart';

// @immutable
// sealed class UserLoginState {}

// final class UserLoginInitialState extends UserLoginState {}

// final class UserLoginLoadingState extends UserLoginState {}

// final class UserLoginSuccessState extends UserLoginState {
//   final UserLoginModel userLoginModel;

//   UserLoginSuccessState({required this.userLoginModel});
// }

// final class UserLoginErrorState extends UserLoginState {
//   final String errorMessage;

//   UserLoginErrorState({required this.errorMessage});
// }

import 'package:udemy_x_ho_growth/utilities/package_export.dart';

@immutable
sealed class UserLoginState {}

final class UserLoginInitialState extends UserLoginState {}

final class UserLoginLoadingState extends UserLoginState {}

final class UserLoginSuccessState extends UserLoginState {
  final UserLoginModel userLoginModel;

  UserLoginSuccessState({required this.userLoginModel});
}

final class UserLoginErrorState extends UserLoginState {
  final String errorMessage;

  UserLoginErrorState({required this.errorMessage});
}
