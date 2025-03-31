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

// import 'package:flutter_bloc/flutter_bloc.dart';
// import 'package:graphql_flutter/graphql_flutter.dart';
// import 'package:udemy_x_ho_growth/controllers/bloc/user_profile/user_profile_event.dart';
// import 'package:udemy_x_ho_growth/controllers/bloc/user_profile/user_profile_state.dart';
// import 'package:udemy_x_ho_growth/graphql_queries/user_profile_query.dart';
// import 'package:udemy_x_ho_growth/models/user_profile_model.dart';
// import 'package:udemy_x_ho_growth/repository/ho_growth_repo.dart';
// import 'package:udemy_x_ho_growth/utilities/custom/common_logic.dart';
// import 'package:udemy_x_ho_growth/utilities/custom/common_sharedPreferences.dart';
// import 'package:udemy_x_ho_growth/utilities/custom/custom_strings.dart';

// class UserProfileBloc extends Bloc<UserProfileEvent, UserProfileState> {
//   UserProfileBloc() : super(UserProfileInitialState()) {
//     on<UserProfileLoadEvent>(_userProfileLoad);
//   }

//   Future<void> _userProfileLoad(
//       UserProfileLoadEvent event, Emitter<UserProfileState> emit) async {
//     print(">>> Fetching User Profile...");

//     emit(UserProfileLoadingState());

//     if (!await CommonLogic.isConnection()) {
//       print(">>> No internet connection.");
//       emit(UserProfileErrorState(errorMessage: CustomStrings.no_internet));
//       return;
//     }

//     try {
//       print(">>> Sending GraphQL Query...");
//       final QueryResult<Object?> result = await Repository.client.query(
//         QueryOptions(document: gql(UserProfileQuery.getUserProfileQuery())),
//       );

//       if (result.hasException) {
//         print(
//             ">>> GraphQL Query Error: ${result.exception!.graphqlErrors[0].message}");
//         emit(UserProfileErrorState(
//             errorMessage: result.exception!.graphqlErrors[0].message));
//       } else {
//         print(">>> User Profile Fetch Successful");

//         final userProfileModel = UserProfileModel.fromJson(result.data!);
//         print(
//             ">>> User: ${userProfileModel.getMe.firstName} ${userProfileModel.getMe.lastName}");

//         // Store user details in shared preferences
//         await CommonSharedPreferences.setUserName(
//             "${userProfileModel.getMe.firstName} ${userProfileModel.getMe.lastName}");
//         await CommonSharedPreferences.setUserEmail(
//             userProfileModel.getMe.email);

//         if (userProfileModel.getMe.userProfile.isNotEmpty) {
//           var profile = userProfileModel.getMe.userProfile[0];

//           print(">>> Mobile Number: ${profile.mobileNo}");
//           await CommonSharedPreferences.setUserMobileNumber(profile.mobileNo);

//           print(">>> Gender: ${profile.gender}");
//           await CommonSharedPreferences.setUserGender(profile.gender);
//         }

//         emit(UserProfileLoadedState(userProfileModel: userProfileModel));
//       }
//     } catch (e) {
//       print(">>> Unexpected Error: $e");
//       emit(UserProfileErrorState(errorMessage: "Unexpected error occurred."));
//     }
//   }
// }

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:graphql_flutter/graphql_flutter.dart';
import 'package:udemy_x_ho_growth/controllers/bloc/user_profile/user_profile_event.dart';
import 'package:udemy_x_ho_growth/controllers/bloc/user_profile/user_profile_state.dart';
import 'package:udemy_x_ho_growth/graphql_queries/user_profile_query.dart';
import 'package:udemy_x_ho_growth/models/user_profile_model.dart';
import 'package:udemy_x_ho_growth/repository/ho_growth_repo.dart';
import 'package:udemy_x_ho_growth/utilities/custom/common_logic.dart';
import 'package:udemy_x_ho_growth/utilities/custom/common_sharedPreferences.dart';
import 'package:udemy_x_ho_growth/utilities/custom/custom_strings.dart';

class UserProfileBloc extends Bloc<UserProfileEvent, UserProfileState> {
  UserProfileBloc() : super(UserProfileInitialState()) {
    on<UserProfileLoadEvent>(_userProfileLoad);
  }

  Future<void> _userProfileLoad(
      UserProfileLoadEvent event, Emitter<UserProfileState> emit) async {
    print(">>> Fetching User Profile...");

    emit(UserProfileLoadingState());

    if (!await CommonLogic.isConnection()) {
      print(">>> No internet connection.");
      emit(UserProfileErrorState(errorMessage: CustomStrings.no_internet));
      return;
    }

    try {
      print(">>> Sending GraphQL Query...");
      final QueryResult<Object?> result = await Repository.client.query(
        QueryOptions(document: gql(UserProfileQuery.getUserProfileQuery())),
      );

      if (result.hasException) {
        print(
            ">>> GraphQL Query Error: ${result.exception!.graphqlErrors[0].message}");
        emit(UserProfileErrorState(
            errorMessage: result.exception!.graphqlErrors[0].message));
      } else {
        print(">>> User Profile Fetch Successful");

        final userProfileModel = UserProfileModel.fromJson(result.data!);
        print(
            ">>> User: ${userProfileModel.getMe.firstName} ${userProfileModel.getMe.lastName}");

        // Store user details in shared preferences
        await CommonSharedPreferences.setUserName(
            "${userProfileModel.getMe.firstName} ${userProfileModel.getMe.lastName}");
        await CommonSharedPreferences.setUserEmail(
            userProfileModel.getMe.email);

        if (userProfileModel.getMe.userProfile.isNotEmpty) {
          var profile = userProfileModel.getMe.userProfile[0];

          print(">>> Mobile Number: ${profile.mobileNo}");
          await CommonSharedPreferences.setUserMobileNumber(profile.mobileNo);

          print(">>> Gender: ${profile.gender}");
          await CommonSharedPreferences.setUserGender(profile.gender);

          // ✅ Save Profile Image URL
          String profileImageUrl = profile.profileImage ?? "";
          print(">>> Profile Image: $profileImageUrl");
          await CommonSharedPreferences.setUserProfileImage(profileImageUrl);
        }

        emit(UserProfileLoadedState(userProfileModel: userProfileModel));
      }
    } catch (e) {
      print(">>> Unexpected Error: $e");
      emit(UserProfileErrorState(errorMessage: "Unexpected error occurred."));
    }
  }
}
