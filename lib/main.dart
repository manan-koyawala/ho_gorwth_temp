import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:udemy_x_ho_growth/utilities/theme.dart';
import 'package:udemy_x_ho_growth/firebase_options.dart';
import 'package:udemy_x_ho_growth/utilities/providers.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:udemy_x_ho_growth/service/navigator_key.dart';
import 'package:udemy_x_ho_growth/routes/routes.dart' as route;
import 'package:udemy_x_ho_growth/controllers/cubit/theme_cubit.dart';
import 'package:udemy_x_ho_growth/utilities/custom/common_sharedPreferences.dart';
// // import 'package:firebase_core/firebase_core.dart';
// // import 'package:flutter/material.dart';
// // import 'package:flutter/services.dart';
// // import 'package:udemy_x_ho_growth/firebase_options.dart';
// // import 'controllers/cubit/theme_cubit.dart';
// // import 'package:flutter_bloc/flutter_bloc.dart';
// // import 'package:udemy_x_ho_growth/utilities/theme.dart';
// // import 'package:udemy_x_ho_growth/utilities/providers.dart';
// // import 'package:udemy_x_ho_growth/service/navigator_key.dart';
// // import 'package:udemy_x_ho_growth/routes/routes.dart' as route;
// // import 'package:udemy_x_ho_growth/utilities/custom/common_sharedPreferences.dart';

// // void main() async {
// //   WidgetsFlutterBinding.ensureInitialized();

// //   // * Firebase inititalization
// //   await Firebase.initializeApp(
// //     options: DefaultFirebaseOptions.currentPlatform,
// //   );

// //   //* shared preference initialize
// //   CommonSharedPreferences.preference().then(
// //     (value) async {
// //       //* Whole Application mode is Portrait
// //       SystemChrome.setPreferredOrientations([
// //         DeviceOrientation.portraitUp,
// //         DeviceOrientation.portraitDown,
// //       ]);

// //       runApp(MyApp());
// //     },
// //   );
// // }

// // class MyApp extends StatelessWidget {
// //   const MyApp({super.key});

// //   @override
// //   Widget build(BuildContext context) {
// //     return MultiBlocProvider(
// //       providers: getProviders(),
// //       child: BlocBuilder<ThemeCubit, AppTheme>(
// //         builder: (context, state) {
// //           return MaterialApp(
// //             themeMode: getThemeMode(state),
// //             theme: lightTheme(),
// //             darkTheme: darkTheme(),
// //             navigatorKey: navigatorKey,
// //             debugShowCheckedModeBanner: false,
// //             onGenerateRoute: route.contoller,
// //             initialRoute: route.splashScreen,
// //           );
// //         },
// //       ),
// //     );
// //   }
// // }

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await dotenv.load(fileName: ".env");

  try {
    // Initialize Firebase
    await Firebase.initializeApp(
        options: DefaultFirebaseOptions.currentPlatform);

    // Initialize shared preferences
    await CommonSharedPreferences.preference();

    // Set application to portrait mode only
    await SystemChrome.setPreferredOrientations([
      DeviceOrientation.portraitUp,
      DeviceOrientation.portraitDown,
    ]);

    runApp(const MyApp());
  } catch (e) {
    debugPrint("Error initializing app: $e");
  }
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: getProviders(),
      child: BlocConsumer<ThemeCubit, AppTheme>(
        listener: (context, state) {},
        builder: (context, state) {
          return GestureDetector(
            onTap: () {
              FocusManager.instance.primaryFocus!.unfocus();
            },
            child: MaterialApp(
              themeMode: getThemeMode(state),
              theme: lightTheme(),
              darkTheme: darkTheme(),
              navigatorKey: navigatorKey,
              debugShowCheckedModeBanner: false,
              onGenerateRoute: route.contoller,
              initialRoute: route.splashScreen,
              // home: CourseEnrollSuccessScreen(courseName: "dasdfd"),
              builder: EasyLoading.init(
                builder: (context, child) {
                  return MediaQuery(
                    data: MediaQuery.of(context)
                        .copyWith(textScaler: const TextScaler.linear(1.0)),
                    child: child!,
                  );
                },
              ),
            ),
          );
        },
      ),
    );
  }
}
