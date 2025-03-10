// import 'package:udemy_x_ho_growth/utilities/package_export.dart';

// @immutable
// sealed class UserLoginEvent {}

// final class UserLoginSubmitEvent extends UserLoginEvent {
//   final String email;
//   final String password;

//   UserLoginSubmitEvent({required this.email, required this.password});
// }

import 'package:udemy_x_ho_growth/utilities/package_export.dart';

@immutable
sealed class UserLoginEvent {}

final class UserLoginSubmitEvent extends UserLoginEvent {
  final String email;
  final String password;

  UserLoginSubmitEvent({required this.email, required this.password});
}
