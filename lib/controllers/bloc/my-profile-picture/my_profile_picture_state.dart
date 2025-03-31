import 'package:udemy_x_ho_growth/models/my_profile_picture_model.dart';

abstract class MyProfilePictureState {
  get userProfileModel => null;
}

class MyProfilePictureInitialState extends MyProfilePictureState {}

class MyProfilePictureLoadingState extends MyProfilePictureState {}

class MyProfilePictureSuccessState extends MyProfilePictureState {
  final MyProfilePictureModel myProfilePictureModel;
  final String message;

  MyProfilePictureSuccessState(
      {required this.myProfilePictureModel, required this.message});
}

class MyProfilePictureErrorState extends MyProfilePictureState {
  final String errorMessage;

  MyProfilePictureErrorState({required this.errorMessage});
}
