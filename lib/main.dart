import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'controllers/cubit/theme_cubit.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:udemy_x_ho_growth/utilities/theme.dart';
import 'package:udemy_x_ho_growth/utilities/providers.dart';
import 'package:udemy_x_ho_growth/service/navigator_key.dart';
import 'package:udemy_x_ho_growth/routes/routes.dart' as route;
import 'package:udemy_x_ho_growth/utilities/custom/common_sharedPreferences.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();

  //* shared preference initialize
  CommonSharedPreferences.preference().then(
    (value) async {
      //* Whole Application mode is Portrait
      SystemChrome.setPreferredOrientations([
        DeviceOrientation.portraitUp,
        DeviceOrientation.portraitDown,
      ]);

      runApp(MyApp());
    },
  );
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
