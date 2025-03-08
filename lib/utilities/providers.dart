import 'package:udemy_x_ho_growth/utilities/package_export.dart';
import 'package:udemy_x_ho_growth/controllers/cubit/theme_cubit.dart';
import 'package:udemy_x_ho_growth/controllers/bloc/user_profile/user_profile_bloc.dart';
import 'package:udemy_x_ho_growth/controllers/bloc/course_detail/course_details_bloc.dart';
import 'package:udemy_x_ho_growth/controllers/bloc/dashboard_courses/dashboard_course_bloc.dart';

getProviders() {
  return [
    BlocProvider(create: (_) => DotIndicatorCubit()),
    BlocProvider(create: (_) => SplashScreenCubit()),
    BlocProvider(create: (_) => DashboardCubit()),
    BlocProvider(create: (_) => ButtonTabCubit()),
    BlocProvider(create: (_) => TopBannerCubit()),
    BlocProvider(create: (_) => ScrollCubit()),
    BlocProvider(create: (_) => SliderCubit()),
    BlocProvider(create: (_) => ExpansionCubit()),
    BlocProvider(create: (_) => ThemeCubit()),
    BlocProvider(create: (_) => UserLoginBloc()),
    BlocProvider(create: (_) => UserProfileBloc()),
    BlocProvider(create: (_) => DashboardCourseBloc()),
    BlocProvider(create: (_) => CourseDetailsBloc()),
  ];
}
