import 'package:flutter/material.dart';
import 'controllers/cubit/theme_cubit.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:udemy_x_ho_growth/utilities/theme.dart';
import 'package:udemy_x_ho_growth/utilities/providers.dart';
import 'package:udemy_x_ho_growth/service/navigator_key.dart';
import 'package:udemy_x_ho_growth/routes/routes.dart' as route;

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: getProviders(),
      child: BlocBuilder<ThemeCubit, AppTheme>(
        builder: (context, state) {
          return MaterialApp(
            themeMode: getThemeMode(state),
            theme: lightTheme(),
            darkTheme: darkTheme(),
            navigatorKey: navigatorKey,
            debugShowCheckedModeBanner: false,
            onGenerateRoute: route.contoller,
            initialRoute: route.splashScreen,
          );
        },
      ),
    );
  }
}
