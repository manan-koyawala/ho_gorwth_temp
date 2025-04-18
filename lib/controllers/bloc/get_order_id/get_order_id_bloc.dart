import 'package:graphql_flutter/graphql_flutter.dart';
import 'package:udemy_x_ho_growth/utilities/package_export.dart';
import 'package:udemy_x_ho_growth/models/get_order_id_model.dart';
import 'package:udemy_x_ho_growth/graphql_queries/get_order_id_query.dart';
import 'package:udemy_x_ho_growth/controllers/bloc/get_order_id/get_order_id_event.dart';
import 'package:udemy_x_ho_growth/controllers/bloc/get_order_id/get_order_id_state.dart';

class GetOrderIdBloc extends Bloc<GetOrderIdEvent, GetOrderIdState> {
  GetOrderIdBloc() : super(GetOrderIdInitialState()) {
    on<GetOrderIdLoadEvent>(_getOrderId);
  }

  _getOrderId(GetOrderIdLoadEvent event, Emitter<GetOrderIdState> emit) async {
    emit(GetOrderIdLoadingState());

    await CommonLogic.isConnection().then((hasInternet) async {
      if (hasInternet) {
        try {
          QueryResult<Object?> result =
              await Repository.client.query(QueryOptions(
                  document: gql(GetOrderIdQuery.getOrderIdQuery(
            CommonSharedPreferences.getUserName(),
            event.courseId,
            event.price,
            event.totalPrice,
            event.subTotal,
            event.countryId,
            event.stateId,
          ))));

          if (result.hasException) {
            printDebug(
                ">>> GET ORDER ID ERROR : ${result.exception!.graphqlErrors[0].message.toString()}");
            emit(GetOrderIdErrorState(
                errorMessage:
                    result.exception!.graphqlErrors[0].message.toString()));
          } else {
            GetOrderIdModel getOrderIdModel =
                GetOrderIdModel.fromJson(result.data!);
            emit(GetOrderIdLoadedState(getOrderIdModel: getOrderIdModel));
            printDebug(">>> GET ORDER ID SUCCESS");
          }
        } catch (e, stacktrace) {
          emit(GetOrderIdErrorState(
              errorMessage: CustomStrings.something_went_wrong));
          printDebug(
              ">>> GET ORDER ID EXCEPTION ${e.toString()} stacktrace ${stacktrace.toString()}");
        }
      } else {
        emit(GetOrderIdErrorState(errorMessage: CustomStrings.no_internet));
      }
    });
  }
}
