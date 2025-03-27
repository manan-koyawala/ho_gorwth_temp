import 'package:graphql_flutter/graphql_flutter.dart';
import 'package:udemy_x_ho_growth/utilities/package_export.dart';
import 'package:udemy_x_ho_growth/models/verify_order_model.dart';
import 'package:udemy_x_ho_growth/graphql_queries/verify_order_query.dart';
import 'package:udemy_x_ho_growth/controllers/bloc/verify_order/verify_order_event.dart';
import 'package:udemy_x_ho_growth/controllers/bloc/verify_order/verify_order_state.dart';

class VerifyOrderBloc extends Bloc<VerifyOrderEvent, VerifyOrderState> {
  VerifyOrderBloc() : super(VerifyOrderInitialState()) {
    on<VerifyOrderStartEvent>(_VerifyOrder);
  }

  _VerifyOrder(
      VerifyOrderStartEvent event, Emitter<VerifyOrderState> emit) async {
    emit(VerifyOrderLoadingState());

    await CommonLogic.isConnection().then((hasInternet) async {
      if (hasInternet) {
        try {
          QueryResult<Object?> result = await Repository.client.query(
              QueryOptions(
                  document: gql(
                      (VerifyOrderQuery.getVerifyOrderQuery(event.orderId)))));

          if (result.hasException) {
            printDebug(
                ">>> VERIFY ORDER ERROR : ${result.exception!.graphqlErrors[0].message.toString()}");
            emit(VerifyOrderErrorState(
                errorMessage:
                    result.exception!.graphqlErrors[0].message.toString()));
          } else {
            VerifyOrderModel verifyOrderModel =
                VerifyOrderModel.fromJson(result.data!);
            emit(VerifyOrderSuccessState(verifyOrderModel: verifyOrderModel));
            printDebug(">>> VERIFY ORDER SUCCESS");
          }
        } catch (e, stacktrace) {
          emit(VerifyOrderErrorState(
              errorMessage: CustomStrings.something_went_wrong));
          printDebug(
              ">>> VERIFY ORDER EXCEPTION ${e.toString()} stacktrace ${stacktrace.toString()}");
        }
      } else {
        emit(VerifyOrderErrorState(errorMessage: CustomStrings.no_internet));
      }
    });
  }
}
