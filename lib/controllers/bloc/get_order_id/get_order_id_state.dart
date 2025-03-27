import 'package:udemy_x_ho_growth/utilities/package_export.dart';
import 'package:udemy_x_ho_growth/models/get_order_id_model.dart';

@immutable
sealed class GetOrderIdState {}

final class GetOrderIdInitialState extends GetOrderIdState {}

final class GetOrderIdLoadingState extends GetOrderIdState {}

final class GetOrderIdLoadedState extends GetOrderIdState {
  final GetOrderIdModel getOrderIdModel;

  GetOrderIdLoadedState({required this.getOrderIdModel});
}

final class GetOrderIdErrorState extends GetOrderIdState {
  final String errorMessage;

  GetOrderIdErrorState({required this.errorMessage});
}

final class GetOrderIdNoInternetState extends GetOrderIdState {}
