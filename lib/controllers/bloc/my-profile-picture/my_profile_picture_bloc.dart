import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:graphql_flutter/graphql_flutter.dart';
import 'package:udemy_x_ho_growth/controllers/bloc/my-profile-picture/my_profile_picture_event.dart';
import 'package:udemy_x_ho_growth/controllers/bloc/my-profile-picture/my_profile_picture_state.dart';
import 'package:udemy_x_ho_growth/graphql_queries/my_profile_picture_query.dart';
import 'package:udemy_x_ho_growth/models/my_profile_picture_model.dart';
import 'package:udemy_x_ho_growth/utilities/package_export.dart';
import 'package:udemy_x_ho_growth/utilities/custom/common_logic.dart';

class MyProfilePictureBloc
    extends Bloc<MyProfilePictureEvent, MyProfilePictureState> {
  MyProfilePictureBloc() : super(MyProfilePictureInitialState()) {
    on<UpdateProfilePictureEvent>(_updateProfilePicture);
  }

  Future<void> _updateProfilePicture(UpdateProfilePictureEvent event,
      Emitter<MyProfilePictureState> emit) async {
    emit(MyProfilePictureLoadingState());

    bool hasInternet = await CommonLogic.isConnection();
    if (!hasInternet) {
      emit(MyProfilePictureErrorState(errorMessage: CustomStrings.no_internet));
      return;
    }

    try {
      final QueryResult result = await Repository.client.mutate(
        MutationOptions(
          document: gql(MyProfilePictureQuery.setMyProfilePictureQuery(
              event.Name, event.Content)),
        ),
      );

      // printDebug(">>>  UPDATE PROFILE RESPONSE: ${result.data}");

      if (result.hasException) {
        String errorMessage = result.exception?.graphqlErrors.isNotEmpty == true
            ? result.exception!.graphqlErrors[0].message
            : "Something went wrong";

        emit(MyProfilePictureErrorState(errorMessage: errorMessage));
        printDebug(">>> UPDATE PROFILE PICTURE ERROR: $errorMessage");
      } else if (result.data != null && result.data!.isNotEmpty) {
        MyProfilePictureModel myProfilePictureModel =
            MyProfilePictureModel.fromJson(result.data!);

        emit(MyProfilePictureSuccessState(
            message: "Profile picture updated successfully!",
            myProfilePictureModel: myProfilePictureModel));

        printDebug(">>> UPDATE PROFILE SUCCESS: ${result.data}");
      } else {
        emit(MyProfilePictureErrorState(
            errorMessage: "Invalid response from server"));
        printDebug(">>> UPDATE PROFILE PICTURE ERROR: Invalid response");
      }
    } catch (e) {
      emit(MyProfilePictureErrorState(errorMessage: "Exception: $e"));
      printDebug(">>> UPDATE PROFILE EXCEPTION: $e");
    }
  }
}
