import 'package:udemy_x_ho_growth/models/countries_model.dart';
import 'package:udemy_x_ho_growth/utilities/package_export.dart';

@immutable
sealed class GetCountriesState {}

final class GetCountriesInitialState extends GetCountriesState {}

final class GetCountriesLoadingState extends GetCountriesState {}

final class GetCountriesLoadedState extends GetCountriesState {
  final CountriesModel countriesModel;

  GetCountriesLoadedState({required this.countriesModel});
}

final class GetCountriesErrorState extends GetCountriesState {
  final String errorMessage;

  GetCountriesErrorState({required this.errorMessage});
}

final class GetCountriesNoInternetState extends GetCountriesState {}
