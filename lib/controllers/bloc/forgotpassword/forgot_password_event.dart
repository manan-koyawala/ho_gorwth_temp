import 'package:udemy_x_ho_growth/utilities/package_export.dart';

@immutable
sealed class ForgetPasswordEvent {}

final class ForgetPasswordSubmitEvent extends ForgetPasswordEvent {
  final String email;

  ForgetPasswordSubmitEvent({required this.email});
}
