import 'package:udemy_x_ho_growth/models/updated_student_profile_model.dart';
import 'package:udemy_x_ho_growth/utilities/package_export.dart';

@immutable
sealed class MyProfileState {}

final class MyProfileInitialState extends MyProfileState {}

final class MyProfileLoadingState extends MyProfileState {}

final class MyProfileSuccessState extends MyProfileState {
  final UpdateStudentProfileModel updateProfileModel;

  MyProfileSuccessState({
    required this.updateProfileModel,
    required String message,
  });
}

final class MyProfileErrorState extends MyProfileState {
  final String errorMessage;

  MyProfileErrorState({required this.errorMessage});
}
