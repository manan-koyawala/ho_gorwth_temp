// import 'package:graphql_flutter/graphql_flutter.dart';
// import 'package:udemy_x_ho_growth/controllers/bloc/Ho-Growth-Profile/ho_growth_profile_event.dart';
// import 'package:udemy_x_ho_growth/controllers/bloc/Ho-Growth-Profile/ho_growth_profile_state.dart';
// import 'package:udemy_x_ho_growth/models/ho_growth_profile_model.dart';
// import 'package:udemy_x_ho_growth/utilities/package_export.dart';
// import 'package:udemy_x_ho_growth/utilities/custom/common_logic.dart';
// import 'package:udemy_x_ho_growth/graphql_queries/ho_growth_profile_query.dart';

// class HoGrowthProfileBloc
//     extends Bloc<HoGrowthProfileEvent, HoGrowthProfileState> {
//   HoGrowthProfileBloc() : super(HoGrowthProfileInitialState()) {
//     on<HoGrowthProfileLoadEvent>(_hoGrowthProfileLoad);
//   }

//   _hoGrowthProfileLoad(HoGrowthProfileLoadEvent event,
//       Emitter<HoGrowthProfileState> emit) async {
//     printDebug(">>> HoGrowthProfileLoadEvent Triggered");

//     emit(HoGrowthProfileInitialState());

//     await CommonLogic.isConnection().then((hasInternet) async {
//       if (hasInternet) {
//         printDebug(">>> Internet Connection Available");

//         try {
//           QueryResult<Object?> result = await Repository.client.query(
//             QueryOptions(document: gql(HoGrowthProfileQuery.getProfielQuery())),
//           );

//           printDebug(">>> GraphQL Query Executed");

//           if (result.hasException) {
//             printDebug(">>> ERROR: ${result.exception}");
//             emit(HoGrowthProfileErrorState(
//                 errorMessage: result.exception.toString()));
//           } else {
//             printDebug(">>> SUCCESS: Received Data");

//             // Print the full GraphQL response before processing it
//             printDebug(">>> GraphQL Response Data: ${result.data}");

//             HoGrowthProfileModel hoGrowthProfileModel =
//                 HoGrowthProfileModel.fromJson(result.data!);
//             emit(HoGrowthProfileLoadedState(
//                 hoGrowthProfileModel: hoGrowthProfileModel));
//             // debugPrint(
//             //     " Token Saved: ${hoGrowthProfileModel.getMe!.access_Token}");
//           }
//         } catch (e) {
//           printDebug(">>> EXCEPTION: $e");
//           emit(HoGrowthProfileErrorState(errorMessage: e.toString()));
//         }
//       } else {
//         printDebug(">>> No Internet Connection");
//         emit(
//             HoGrowthProfileErrorState(errorMessage: CustomStrings.no_internet));
//       }
//     });
//   }
// }

import 'package:graphql_flutter/graphql_flutter.dart';
import 'package:udemy_x_ho_growth/controllers/bloc/Ho-Growth-Profile/ho_growth_profile_event.dart';
import 'package:udemy_x_ho_growth/controllers/bloc/Ho-Growth-Profile/ho_growth_profile_state.dart';
import 'package:udemy_x_ho_growth/models/ho_growth_profile_model.dart';
import 'package:udemy_x_ho_growth/utilities/package_export.dart';
import 'package:udemy_x_ho_growth/utilities/custom/common_logic.dart';
import 'package:udemy_x_ho_growth/graphql_queries/ho_growth_profile_query.dart';

class HoGrowthProfileBloc
    extends Bloc<HoGrowthProfileEvent, HoGrowthProfileState> {
  HoGrowthProfileBloc() : super(HoGrowthProfileInitialState()) {
    on<HoGrowthProfileLoadEvent>(_hoGrowthProfileLoad);
  }

  _hoGrowthProfileLoad(HoGrowthProfileLoadEvent event,
      Emitter<HoGrowthProfileState> emit) async {
    debugPrint(">>> HoGrowthProfileLoadEvent Triggered");

    emit(HoGrowthProfileLoadingState()); // Show loading state

    await CommonLogic.isConnection().then((hasInternet) async {
      if (!hasInternet) {
        debugPrint(">>> No Internet Connection");
        emit(
            HoGrowthProfileErrorState(errorMessage: CustomStrings.no_internet));
        return;
      }

      debugPrint(">>> Internet Connection Available");

      try {
        String token = CommonSharedPreferences.getUserToken(); // Get token

        debugPrint(">>> Retrieved Token for API Call: $token");

        if (token.isEmpty) {
          debugPrint(">>> ERROR: Token is missing, aborting API call!");
          emit(HoGrowthProfileErrorState(errorMessage: "Token is missing"));
          return;
        }

        Map<String, String> headers = {
          'Authorization': 'Bearer $token',
        };

        debugPrint(">>> Sending GraphQL Request with Headers: $headers");

        QueryResult<Object?> result = await Repository.client.query(
          QueryOptions(
            document: gql(HoGrowthProfileQuery.getProfielQuery()),
            context: Context().withEntry(
              HttpLinkHeaders(headers: headers),
            ),
          ),
        );

        debugPrint(">>> GraphQL Query Executed");

        if (result.hasException) {
          debugPrint(">>> GraphQL ERROR: ${result.exception}");
          debugPrint(
              ">>> GraphQL Exception Details: ${result.exception!.graphqlErrors}");
          emit(HoGrowthProfileErrorState(
              errorMessage: result.exception.toString()));
        } else {
          debugPrint(">>> SUCCESS: Received Data");
          debugPrint(">>> GraphQL Response Data: ${result.data}");

          HoGrowthProfileModel hoGrowthProfileModel =
              HoGrowthProfileModel.fromJson(result.data!);

          emit(HoGrowthProfileLoadedState(
              hoGrowthProfileModel: hoGrowthProfileModel));
        }
      } catch (e) {
        debugPrint(">>> EXCEPTION: $e");
        emit(HoGrowthProfileErrorState(errorMessage: e.toString()));
      }
    });
  }
}
