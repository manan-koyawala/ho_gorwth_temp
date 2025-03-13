import 'package:udemy_x_ho_growth/models/GoogleSignInModel.dart';
import 'package:udemy_x_ho_growth/utilities/package_export.dart';

@immutable
sealed class SocialLoginState {}

final class SocialLoginInitial extends SocialLoginState {}

final class SocialLoginLoading extends SocialLoginState {}

final class SocialLoginSuccess extends SocialLoginState {
  final GoogleSignInModel googleSignInModel;

  SocialLoginSuccess({required this.googleSignInModel});
}

final class SocialLoginError extends SocialLoginState {
  final String errorMessage;

  SocialLoginError({required this.errorMessage});
}
