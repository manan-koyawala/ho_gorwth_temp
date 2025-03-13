import 'package:udemy_x_ho_growth/models/ho_growth_profile_model.dart';
import 'package:udemy_x_ho_growth/utilities/package_export.dart';

@immutable
sealed class HoGrowthProfileState {}

final class HoGrowthProfileInitialState extends HoGrowthProfileState {}

final class HoGrowthProfileLoadingState extends HoGrowthProfileState {}

final class HoGrowthProfileLoadedState extends HoGrowthProfileState {
  final HoGrowthProfileModel hoGrowthProfileModel;

  HoGrowthProfileLoadedState({
    required this.hoGrowthProfileModel,
  });
}

final class HoGrowthProfileErrorState extends HoGrowthProfileState {
  final String errorMessage;

  HoGrowthProfileErrorState({required this.errorMessage});
}
