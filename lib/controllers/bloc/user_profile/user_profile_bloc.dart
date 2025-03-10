// import 'package:graphql_flutter/graphql_flutter.dart';
// import 'package:udemy_x_ho_growth/utilities/package_export.dart';
// import 'package:udemy_x_ho_growth/utilities/custom/common_logic.dart';
// import 'package:udemy_x_ho_growth/graphql_queries/user_profile_query.dart';
// import 'package:udemy_x_ho_growth/controllers/bloc/user_profile/user_profile_event.dart';
// import 'package:udemy_x_ho_growth/controllers/bloc/user_profile/user_profile_state.dart';

// class UserProfileBloc extends Bloc<UserProfileEvent, UserProfileState> {
//   UserProfileBloc() : super(UserProfileInitialState()) {
//     on<UserProfileLoadEvent>(_userProfileLoad);
//   }

//   _userProfileLoad(
//       UserProfileLoadEvent event, Emitter<UserProfileState> emit) async {
//     emit(UserProfileInitialState());

//     await CommonLogic.isConnection().then((hasInternet) async {
//       if (hasInternet) {
//         late QueryResult<Object?> result;
//         try {
//           result = await Repository.client.query(QueryOptions(
//               document: gql(UserProfileQuery.getUserProfileQuery())));

//           if (result.hasException) {
//             printDebug(
//                 ">>> USER PROFILE ERROR : ${result.exception!.graphqlErrors[0].message.toString()}");
//           } else {
//             printDebug(">>> USER PROFILE SUCCESS");
//             UserProfileModel userProfileModel =
//                 UserProfileModel.fromJson(result.data!);
//             emit(UserProfileLoadedState(userProfileModel: userProfileModel));
//           }
//         } catch (e) {
//           printDebug(">>> USER PROFILE EXCEPTION");
//         }
//       } else {
//         printDebug(">>> ${CustomStrings.no_internet}");
//       }
//     });
//   }
// }

import 'package:graphql_flutter/graphql_flutter.dart';
import 'package:udemy_x_ho_growth/utilities/package_export.dart';
import 'package:udemy_x_ho_growth/utilities/custom/common_logic.dart';
import 'package:udemy_x_ho_growth/graphql_queries/user_profile_query.dart';
import 'package:udemy_x_ho_growth/controllers/bloc/user_profile/user_profile_event.dart';
import 'package:udemy_x_ho_growth/controllers/bloc/user_profile/user_profile_state.dart';

class UserProfileBloc extends Bloc<UserProfileEvent, UserProfileState> {
  UserProfileBloc() : super(UserProfileInitialState()) {
    on<UserProfileLoadEvent>(_userProfileLoad);
  }

  _userProfileLoad(
      UserProfileLoadEvent event, Emitter<UserProfileState> emit) async {
    emit(UserProfileInitialState());

    await CommonLogic.isConnection().then((hasInternet) async {
      if (hasInternet) {
        late QueryResult<Object?> result;
        try {
          result = await Repository.client.query(QueryOptions(
              document: gql(UserProfileQuery.getUserProfileQuery())));

          if (result.hasException) {
            printDebug(
                ">>> USER PROFILE ERROR : ${result.exception!.graphqlErrors[0].message.toString()}");
          } else {
            printDebug(">>> USER PROFILE SUCCESS");
            UserProfileModel userProfileModel =
                UserProfileModel.fromJson(result.data!);
            emit(UserProfileLoadedState(userProfileModel: userProfileModel));
          }
        } catch (e) {
          printDebug(">>> USER PROFILE EXCEPTION");
        }
      } else {
        printDebug(">>> ${CustomStrings.no_internet}");
      }
    });
  }
}
