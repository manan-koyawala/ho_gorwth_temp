import 'package:udemy_x_ho_growth/utilities/package_export.dart';

@immutable
sealed class SocialLoginEvent {}

final class SendGoogleApiData extends SocialLoginEvent {
  final String emailId;
  final String name;
  final String signInType;

  SendGoogleApiData({
    required this.emailId,
    required this.name,
    required this.signInType,
  });
}
