// import 'package:flutter/material.dart';
// import 'package:flutter/services.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';
// import 'package:firebase_core/firebase_core.dart';
// import 'package:udemy_x_ho_growth/utilities/theme.dart';
// import 'package:udemy_x_ho_growth/firebase_options.dart';
// import 'package:udemy_x_ho_growth/utilities/providers.dart';

// import 'package:udemy_x_ho_growth/service/navigator_key.dart';
// import 'package:udemy_x_ho_growth/routes/routes.dart' as route;
// import 'package:udemy_x_ho_growth/controllers/cubit/theme_cubit.dart';
// import 'package:udemy_x_ho_growth/utilities/custom/common_sharedPreferences.dart';

// void main() async {
//   WidgetsFlutterBinding.ensureInitialized();

//   // * Firebase inititalization
//   await Firebase.initializeApp(
//     options: DefaultFirebaseOptions.currentPlatform,
//   );

//   //* shared preference initialize
//   CommonSharedPreferences.preference().then(
//     (value) async {
//       //* Whole Application mode is Portrait
//       SystemChrome.setPreferredOrientations([
//         DeviceOrientation.portraitUp,
//         DeviceOrientation.portraitDown,
//       ]);

//       runApp(MyApp());
//     },
//   );
// }

// class MyApp extends StatelessWidget {
//   const MyApp({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return MultiBlocProvider(
//       providers: getProviders(),
//       child: BlocBuilder<ThemeCubit, AppTheme>(
//         builder: (context, state) {
//           return MaterialApp(
//             themeMode: getThemeMode(state),
//             theme: lightTheme(),
//             darkTheme: darkTheme(),
//             navigatorKey: navigatorKey,
//             debugShowCheckedModeBanner: false,
//             onGenerateRoute: route.contoller,
//             initialRoute: route.splashScreen,
//           );
//         },
//       ),
//     );
//   }
// }

// import 'package:flutter/material.dart';
// import 'package:flutter/services.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';
// import 'package:firebase_core/firebase_core.dart';
// import 'package:udemy_x_ho_growth/utilities/theme.dart';
// import 'package:udemy_x_ho_growth/firebase_options.dart';
// import 'package:udemy_x_ho_growth/utilities/providers.dart';
// import 'package:udemy_x_ho_growth/service/navigator_key.dart';
// import 'package:udemy_x_ho_growth/routes/routes.dart' as route;
// import 'package:udemy_x_ho_growth/controllers/cubit/theme_cubit.dart';
// import 'package:udemy_x_ho_growth/utilities/custom/common_sharedPreferences.dart';

// Future<void> main() async {
//   WidgetsFlutterBinding.ensureInitialized();

//   try {
//     // Initialize Firebase
//     await Firebase.initializeApp(
//       options: DefaultFirebaseOptions.currentPlatform,
//     );
//   } catch (e) {
//     debugPrint("Firebase initialization error: $e");
//   }

//   // Initialize shared preferences
//   await CommonSharedPreferences.preference();

//   // Lock the app to portrait mode
//   await SystemChrome.setPreferredOrientations([
//     DeviceOrientation.portraitUp,
//     DeviceOrientation.portraitDown,
//   ]);

//   runApp(const MyApp());
// }

// class MyApp extends StatelessWidget {
//   const MyApp({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return MultiBlocProvider(
//       providers: getProviders(),
//       child: BlocBuilder<ThemeCubit, AppTheme>(
//         builder: (context, state) {
//           return MaterialApp(
//             themeMode: getThemeMode(state),
//             theme: lightTheme(),
//             darkTheme: darkTheme(),
//             navigatorKey: navigatorKey,
//             debugShowCheckedModeBanner: false,
//             onGenerateRoute: route.contoller,
//             initialRoute: route.splashScreen,
//           );
//         },
//       ),
//     );
//   }
// }

// import 'package:flutter/material.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';
// import 'package:graphql_flutter/graphql_flutter.dart';
// import 'package:firebase_core/firebase_core.dart';
// import 'package:udemy_x_ho_growth/utilities/theme.dart';
// import 'package:udemy_x_ho_growth/firebase_options.dart';
// import 'package:udemy_x_ho_growth/utilities/providers.dart';
// import 'package:udemy_x_ho_growth/service/navigator_key.dart';
// import 'package:udemy_x_ho_growth/routes/routes.dart' as route;
// import 'package:udemy_x_ho_growth/controllers/cubit/theme_cubit.dart';
// import 'package:udemy_x_ho_growth/utilities/custom/common_sharedPreferences.dart';

// Future<void> main() async {
//   WidgetsFlutterBinding.ensureInitialized();

//   try {
//     await Firebase.initializeApp(
//       options: DefaultFirebaseOptions.currentPlatform,
//     );
//   } catch (e) {
//     debugPrint("Firebase initialization error: $e");
//   }

//   await CommonSharedPreferences.preference();

//   final HttpLink httpLink = HttpLink('https://uatapi.hogrowth.com/api/graphql');
//   final ValueNotifier<GraphQLClient> client = ValueNotifier(
//     GraphQLClient(
//       link: httpLink,
//       cache: GraphQLCache(),
//     ),
//   );

//   runApp(
//     GraphQLProvider(
//       client: client,
//       child: MyApp(client: client.value),
//     ),
//   );
// }

// class MyApp extends StatelessWidget {
//   final GraphQLClient client;

//   const MyApp({required this.client, Key? key}) : super(key: key);

//   @override
//   Widget build(BuildContext context) {
//     return MultiBlocProvider(
//       providers: getProviders(),
//       child: BlocBuilder<ThemeCubit, AppTheme>(
//         builder: (context, state) {
//           return MaterialApp(
//             themeMode: getThemeMode(state),
//             theme: lightTheme(),
//             darkTheme: darkTheme(),
//             navigatorKey: navigatorKey,
//             debugShowCheckedModeBanner: false,
//             onGenerateRoute: route.contoller,
//             initialRoute: route.splashScreen,
//           );
//         },
//       ),
//     );
//   }
// }

//forgetpassword
// import 'package:flutter/material.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';
// import 'package:graphql_flutter/graphql_flutter.dart';
// import 'package:firebase_core/firebase_core.dart';
// import 'package:udemy_x_ho_growth/screens/forgotpassword/bloc/auth_repository.dart';
// import 'package:udemy_x_ho_growth/screens/forgotpassword/bloc/forgot_password_bloc.dart';
// import 'package:udemy_x_ho_growth/utilities/theme.dart';
// import 'package:udemy_x_ho_growth/firebase_options.dart';
// import 'package:udemy_x_ho_growth/utilities/providers.dart';
// import 'package:udemy_x_ho_growth/service/navigator_key.dart';
// import 'package:udemy_x_ho_growth/routes/routes.dart' as route;
// import 'package:udemy_x_ho_growth/controllers/cubit/theme_cubit.dart';
// import 'package:udemy_x_ho_growth/utilities/custom/common_sharedPreferences.dart';
// import 'package:udemy_x_ho_growth/screens/forgot_password_screen.dart';

// Future<void> main() async {
//   WidgetsFlutterBinding.ensureInitialized();

//   try {
//     await Firebase.initializeApp(
//       options: DefaultFirebaseOptions.currentPlatform,
//     );
//   } catch (e) {
//     debugPrint("Firebase initialization error: $e");
//   }

//   await CommonSharedPreferences.preference();

//   final HttpLink httpLink = HttpLink("https://uatapi.hogrowth.com/api/graphql");
//   final GraphQLClient client = GraphQLClient(
//     link: httpLink,
//     cache: GraphQLCache(),
//   );

//   runApp(MyApp(client: client));
// }

// class MyApp extends StatelessWidget {
//   final GraphQLClient client;

//   const MyApp({required this.client, Key? key}) : super(key: key);

//   @override
//   Widget build(BuildContext context) {
//     return MultiBlocProvider(
//       providers: [
//         BlocProvider(
//             create: (context) =>
//                 ForgotPasswordBloc(AuthRepository(client: client))),
//         ...getProviders(), // Keep existing providers for theme, auth, etc.
//       ],
//       child: BlocBuilder<ThemeCubit, AppTheme>(
//         builder: (context, state) {
//           return MaterialApp(
//             title: 'Flutter GraphQL Forgot Password',
//             themeMode: getThemeMode(state),
//             theme: lightTheme(),
//             darkTheme: darkTheme(),
//             navigatorKey: navigatorKey,
//             debugShowCheckedModeBanner: false,
//             onGenerateRoute: route.contoller,
//             initialRoute: route.splashScreen,
//             home:
//                 ForgotPasswordScreen(), // Set Forgot Password as the starting screen
//           );
//         },
//       ),
//     );
//   }
// }

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:graphql_flutter/graphql_flutter.dart';
import 'package:firebase_core/firebase_core.dart';

import 'package:udemy_x_ho_growth/screens/forgotpassword/bloc/auth_repository.dart';
import 'package:udemy_x_ho_growth/screens/forgotpassword/bloc/forgot_password_bloc.dart';
import 'package:udemy_x_ho_growth/screens/verification/bloc/verification_bloc.dart';

import 'package:udemy_x_ho_growth/utilities/theme.dart';
import 'package:udemy_x_ho_growth/firebase_options.dart';
import 'package:udemy_x_ho_growth/utilities/providers.dart';
import 'package:udemy_x_ho_growth/service/navigator_key.dart';
import 'package:udemy_x_ho_growth/routes/routes.dart' as route;
import 'package:udemy_x_ho_growth/controllers/cubit/theme_cubit.dart';
import 'package:udemy_x_ho_growth/utilities/custom/common_sharedPreferences.dart';
import 'package:udemy_x_ho_growth/screens/forgot_password_screen.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  await CommonSharedPreferences.preference();

  final HttpLink httpLink = HttpLink("https://uatapi.hogrowth.com/api/graphql");

  final ValueNotifier<GraphQLClient> client = ValueNotifier(
    GraphQLClient(
      link: httpLink,
      cache: GraphQLCache(),
    ),
  );

  runApp(MyApp(client: client));
}

class MyApp extends StatelessWidget {
  final ValueNotifier<GraphQLClient> client;

  const MyApp({required this.client, Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return GraphQLProvider(
      client: client,
      child: MultiBlocProvider(
        providers: [
          BlocProvider(
              create: (context) =>
                  ForgotPasswordBloc(context.read<AuthRepository>())),
          BlocProvider(
              create: (context) =>
                  VerificationBloc(context.read<AuthRepository>())),
          ...getProviders(),
        ],
        child: BlocBuilder<ThemeCubit, AppTheme>(
          builder: (context, state) {
            return MaterialApp(
              title: 'Flutter GraphQL Forgot Password',
              themeMode: getThemeMode(state),
              theme: lightTheme(),
              darkTheme: darkTheme(),
              navigatorKey: navigatorKey,
              debugShowCheckedModeBanner: false,
              onGenerateRoute: route.contoller,
              initialRoute: route.splashScreen,
              home: ForgotPasswordScreen(),
            );
          },
        ),
      ),
    );
  }
}
