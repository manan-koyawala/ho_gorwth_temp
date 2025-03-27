import 'package:udemy_x_ho_growth/utilities/package_export.dart';
import 'package:udemy_x_ho_growth/models/verify_order_model.dart';

@immutable
sealed class VerifyOrderState {}

final class VerifyOrderInitialState extends VerifyOrderState {}

final class VerifyOrderLoadingState extends VerifyOrderState {}

final class VerifyOrderSuccessState extends VerifyOrderState {
  final VerifyOrderModel verifyOrderModel;

  VerifyOrderSuccessState({required this.verifyOrderModel});
}

final class VerifyOrderErrorState extends VerifyOrderState {
  final String errorMessage;

  VerifyOrderErrorState({required this.errorMessage});
}

final class VerifyOrderNoInternetState extends VerifyOrderState {}
