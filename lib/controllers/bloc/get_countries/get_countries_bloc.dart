import 'package:graphql_flutter/graphql_flutter.dart';
import 'package:udemy_x_ho_growth/models/countries_model.dart';
import 'package:udemy_x_ho_growth/utilities/package_export.dart';
import 'package:udemy_x_ho_growth/graphql_queries/countries_query.dart';
import 'package:udemy_x_ho_growth/controllers/bloc/get_countries/get_countries_event.dart';
import 'package:udemy_x_ho_growth/controllers/bloc/get_countries/get_countries_state.dart';

class GetCountriesBloc extends Bloc<GetCountriesEvent, GetCountriesState> {
  GetCountriesBloc() : super(GetCountriesInitialState()) {
    on<GetCountriesLoadEvent>(_getCountries);
  }

  _getCountries(
      GetCountriesEvent event, Emitter<GetCountriesState> emit) async {
    emit(GetCountriesLoadingState());
    await CommonLogic.isConnection().then((hasInternet) async {
      if (hasInternet) {
        try {
          QueryResult<Object?> result = await Repository.client.query(
              QueryOptions(document: gql(CountriesQuery.getCountriesQuery())));

          if (result.hasException) {
            printDebug(
                ">>> GET COUNTRIES ERROR : ${result.exception!.graphqlErrors[0].message.toString()}");
            emit(GetCountriesErrorState(
                errorMessage:
                    result.exception!.graphqlErrors[0].message.toString()));
          } else {
            CountriesModel countriesModel =
                CountriesModel.fromJson(result.data!);
            emit(GetCountriesLoadedState(countriesModel: countriesModel));
            printDebug(
                ">>> GET COUNTRIES SUCCESS ${countriesModel.getCountriesWithCode[0]}");
          }
        } catch (e, stacktrace) {
          emit(GetCountriesErrorState(
              errorMessage: CustomStrings.something_went_wrong));
          printDebug(
              ">>> GET COUNTRIES ERROR ${e.toString()} stacktrace ${stacktrace.toString()}");
        }
      } else {
        emit(GetCountriesNoInternetState());
      }
    });
  }
}
