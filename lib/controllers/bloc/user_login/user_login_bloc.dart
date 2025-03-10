// import 'package:graphql_flutter/graphql_flutter.dart';
// import 'package:udemy_x_ho_growth/utilities/package_export.dart';
// import 'package:udemy_x_ho_growth/utilities/custom/common_logic.dart';

// class UserLoginBloc extends Bloc<UserLoginEvent, UserLoginState> {
//   UserLoginBloc() : super(UserLoginInitialState()) {
//     on<UserLoginSubmitEvent>(_loginUser);
//   }

//   _loginUser(UserLoginSubmitEvent event, Emitter<UserLoginState> emit) async {
//     emit(UserLoginLoadingState());
//     await CommonLogic.isConnection().then((hasInternet) async {
//       if (hasInternet) {
//         late QueryResult<Object?> result;
//         try {
//           result = await Repository.client.mutate(MutationOptions(
//               document: gql(UserLoginQuery.getUserLoginQuery(
//                   event.email, event.password))));

//           if (result.hasException) {
//             emit(UserLoginErrorState(
//                 errorMessage:
//                     result.exception!.graphqlErrors[0].message.toString()));
//             printDebug(
//                 ">>> USER LOGIN ERROR : ${result.exception!.graphqlErrors[0].message.toString()}");
//           } else {
//             UserLoginModel userLoginModel =
//                 UserLoginModel.fromJson(result.data!);
//             emit(UserLoginSuccessState(userLoginModel: userLoginModel));
//             printDebug(
//                 ">>> USER LOGIN SUCCESS ${userLoginModel.loginUser?.access_token}");
//           }
//         } catch (e) {
//           emit(UserLoginErrorState(
//               errorMessage:
//                   result.exception!.graphqlErrors[0].message.toString()));
//           printDebug(
//               ">>> USER LOGIN EXCEPTION : ${result.exception!.graphqlErrors[0].message.toString()}");
//         }
//       } else {
//         emit(UserLoginErrorState(errorMessage: CustomStrings.no_internet));
//       }
//     });
//   }
// }

import 'package:graphql_flutter/graphql_flutter.dart';
import 'package:udemy_x_ho_growth/utilities/package_export.dart';
import 'package:udemy_x_ho_growth/utilities/custom/common_logic.dart';

class UserLoginBloc extends Bloc<UserLoginEvent, UserLoginState> {
  UserLoginBloc() : super(UserLoginInitialState()) {
    on<UserLoginSubmitEvent>(_loginUser);
  }

  _loginUser(UserLoginSubmitEvent event, Emitter<UserLoginState> emit) async {
    emit(UserLoginLoadingState());
    await CommonLogic.isConnection().then((hasInternet) async {
      if (hasInternet) {
        late QueryResult<Object?> result;
        try {
          result = await Repository.client.mutate(MutationOptions(
              document: gql(UserLoginQuery.getUserLoginQuery(
                  event.email, event.password))));

          if (result.hasException) {
            emit(UserLoginErrorState(
                errorMessage:
                    result.exception!.graphqlErrors[0].message.toString()));
            printDebug(
                ">>> USER LOGIN ERROR : ${result.exception!.graphqlErrors[0].message.toString()}");
          } else {
            UserLoginModel userLoginModel =
                UserLoginModel.fromJson(result.data!);
            emit(UserLoginSuccessState(userLoginModel: userLoginModel));
            printDebug(
                ">>> USER LOGIN SUCCESS ${userLoginModel.loginUser?.access_token}");
          }
        } catch (e) {
          emit(UserLoginErrorState(
              errorMessage:
                  result.exception!.graphqlErrors[0].message.toString()));
          printDebug(
              ">>> USER LOGIN EXCEPTION : ${result.exception!.graphqlErrors[0].message.toString()}");
        }
      } else {
        emit(UserLoginErrorState(errorMessage: CustomStrings.no_internet));
      }
    });
  }
}
