import 'package:udemy_x_ho_growth/utilities/package_export.dart';

@immutable
sealed class GetOrderIdEvent {}

final class GetOrderIdLoadEvent extends GetOrderIdEvent {
  final String courseId;
  final String price;
  final String totalPrice;
  final String subTotal;
  final String countryId;
  final String stateId;

  GetOrderIdLoadEvent({
    required this.courseId,
    required this.price,
    required this.totalPrice,
    required this.subTotal,
    required this.countryId,
    required this.stateId,
  });
}
