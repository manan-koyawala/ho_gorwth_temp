import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:graphql_flutter/graphql_flutter.dart';
import 'package:udemy_x_ho_growth/controllers/bloc/myprofile/my_profile.event.dart';
import 'package:udemy_x_ho_growth/controllers/bloc/myprofile/my_profile_state.dart';
import 'package:udemy_x_ho_growth/graphql_queries/my_profile_query.dart';

import 'package:udemy_x_ho_growth/models/updated_student_profile_model.dart';
import 'package:udemy_x_ho_growth/utilities/package_export.dart';
import 'package:udemy_x_ho_growth/utilities/custom/common_logic.dart';

class MyProfileBloc extends Bloc<MyProfileEvent, MyProfileState> {
  MyProfileBloc() : super(MyProfileInitialState()) {
    on<UpdateMyProfileEvent>(_updateProfile);
  }

  Future<void> _updateProfile(
      UpdateMyProfileEvent event, Emitter<MyProfileState> emit) async {
    emit(MyProfileLoadingState());

    bool hasInternet = await CommonLogic.isConnection();
    if (!hasInternet) {
      emit(MyProfileErrorState(errorMessage: CustomStrings.no_internet));
      return;
    }

    try {
      // GraphQL mutation call with variables
      final QueryResult<Object?> result = await Repository.client.mutate(
        MutationOptions(
          document: gql(UpdateStudentProfileQuery.setUpdateStudentProfileQuery(
              event.fullName, // Argument 1
              event.email,
              event.gender, // Argument 2
              event.dob, // Argument 3
              event.mobileNo, // Argument 4
              event.mobileNoStdCode, // Argument 5
              event.countryId, // Argument 6
              event.stateId, // Argument 7
              event.cityId, // Argument 8
              event.pincode,
              event.profileImage // Argument 9
              )),
        ),
      );

      // Debugging: Printing the full GraphQL response
      printDebug(">>>  UPDATE PROFILE RESPONSE: ${result.data}");

      if (result.hasException) {
        // Handling GraphQL errors
        String errorMessage = result.exception?.graphqlErrors.isNotEmpty == true
            ? result.exception!.graphqlErrors[0].message
            : "Something went wrong";

        emit(MyProfileErrorState(errorMessage: errorMessage));
        printDebug(">>> UPDATE PROFILE ERROR: $errorMessage");
      } else if (result.data != null && result.data!.isNotEmpty) {
        // Parsing the response into the model
        UpdateStudentProfileModel profileModel =
            UpdateStudentProfileModel.fromJson(result.data!);

        emit(MyProfileSuccessState(
            message: "Profile updated successfully!",
            updateProfileModel: profileModel));

        printDebug(">>> UPDATE PROFILE SUCCESS: ${result.data}");
      } else {
        emit(MyProfileErrorState(errorMessage: "Invalid response from server"));
        printDebug(">>> UPDATE PROFILE ERROR: Invalid response");
      }
    } catch (e) {
      emit(MyProfileErrorState(errorMessage: "Exception: $e"));
      printDebug(">>> UPDATE PROFILE EXCEPTION: $e");
    }
  }
}
