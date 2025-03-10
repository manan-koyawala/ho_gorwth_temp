// import 'package:udemy_x_ho_growth/utilities/package_export.dart';

// @immutable
// sealed class UserProfileEvent {}

// final class UserProfileLoadEvent extends UserProfileEvent {}

import 'package:udemy_x_ho_growth/utilities/package_export.dart';

@immutable
sealed class UserProfileEvent {}

final class UserProfileLoadEvent extends UserProfileEvent {}
