import 'package:udemy_x_ho_growth/utilities/package_export.dart';

@immutable
sealed class UserProfileState {
  get userProfileModel => null;

  get newProfileImageUrl => null;

  get fullApiResponse => null;

  get imageUrl => null;

  get myProfilePictureModel => null;
}

final class UserProfileInitialState extends UserProfileState {}

final class UserProfileLoadingState extends UserProfileState {}

final class UserProfileLoadedState extends UserProfileState {
  final UserProfileModel userProfileModel;

  UserProfileLoadedState({required this.userProfileModel});

  get profile => null;
}

final class UserProfileErrorState extends UserProfileState {
  final String errorMessage;

  UserProfileErrorState({required this.errorMessage});
}
