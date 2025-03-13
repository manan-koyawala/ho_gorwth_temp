import 'package:udemy_x_ho_growth/utilities/package_export.dart';

@immutable
sealed class HoGrowthProfileEvent {}

final class HoGrowthProfileLoadEvent extends HoGrowthProfileEvent {}
