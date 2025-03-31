import 'package:flutter/foundation.dart';
import 'package:udemy_x_ho_growth/utilities/package_export.dart';

@immutable
abstract class MyProfilePictureEvent {}

class UpdateProfilePictureEvent extends MyProfilePictureEvent {
  final String Name;
  final String Content;

  UpdateProfilePictureEvent({
    required this.Name,
    required this.Content,
  });
}
