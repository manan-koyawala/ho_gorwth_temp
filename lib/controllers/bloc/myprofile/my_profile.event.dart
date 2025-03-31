import 'package:udemy_x_ho_growth/utilities/package_export.dart';

@immutable
sealed class MyProfileEvent {}

final class UpdateMyProfileEvent extends MyProfileEvent {
  final String email;
  final String fullName;
  final String gender;
  final String dob;
  final String mobileNo;
  final String mobileNoStdCode;
  final String countryId;
  final String stateId;
  final String cityId;
  final String pincode;
  final String? profileImage; // Allow null for optional images

  UpdateMyProfileEvent({
    required this.email,
    required this.fullName,
    required this.gender,
    required this.dob,
    required this.mobileNo,
    required this.mobileNoStdCode,
    required this.countryId,
    required this.stateId,
    required this.cityId,
    required this.pincode,
    this.profileImage, // Properly assign profileImage
  });
}
