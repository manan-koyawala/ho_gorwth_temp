import 'package:udemy_x_ho_growth/utilities/package_export.dart';

@immutable
sealed class VerifyOrderEvent {}

final class VerifyOrderStartEvent extends VerifyOrderEvent {
  final String orderId;

  VerifyOrderStartEvent({required this.orderId});
}
