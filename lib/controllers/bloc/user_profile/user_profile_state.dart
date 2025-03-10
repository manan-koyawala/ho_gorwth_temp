// import 'package:udemy_x_ho_growth/utilities/package_export.dart';

// @immutable
// sealed class UserProfileState {}

// final class UserProfileInitialState extends UserProfileState {}

// final class UserProfileLoadingState extends UserProfileState {}

// final class UserProfileLoadedState extends UserProfileState {
//   final UserProfileModel userProfileModel;

//   UserProfileLoadedState({required this.userProfileModel});
// }

// final class UserProfileErrorState extends UserProfileState {
//   final String errorMessage;

//   UserProfileErrorState({required this.errorMessage});
// }

import 'package:udemy_x_ho_growth/utilities/package_export.dart';

@immutable
sealed class UserProfileState {}

final class UserProfileInitialState extends UserProfileState {}

final class UserProfileLoadingState extends UserProfileState {}

final class UserProfileLoadedState extends UserProfileState {
  final UserProfileModel userProfileModel;

  UserProfileLoadedState({required this.userProfileModel});
}

final class UserProfileErrorState extends UserProfileState {
  final String errorMessage;

  UserProfileErrorState({required this.errorMessage});
}
