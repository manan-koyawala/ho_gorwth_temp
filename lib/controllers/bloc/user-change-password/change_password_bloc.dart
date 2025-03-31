import 'package:graphql_flutter/graphql_flutter.dart';

import 'package:udemy_x_ho_growth/controllers/bloc/user-change-password/chnage-password_event.dart';
import 'package:udemy_x_ho_growth/controllers/bloc/user-change-password/chnage-password_state.dart';
import 'package:udemy_x_ho_growth/graphql_queries/change_password_query.dart';
import 'package:udemy_x_ho_growth/models/change_password_model.dart';
import 'package:udemy_x_ho_growth/utilities/package_export.dart';
import 'package:udemy_x_ho_growth/utilities/custom/common_logic.dart';

class ChangePasswordBloc
    extends Bloc<ChangePasswordEvent, ChangePasswordState> {
  ChangePasswordBloc() : super(ChangePasswordInitialState()) {
    on<SubmitChangePasswordData>(_changePassword);
  }

  Future<void> _changePassword(
      SubmitChangePasswordData event, Emitter<ChangePasswordState> emit) async {
    emit(ChangePasswordLoadingState());

    bool hasInternet = await CommonLogic.isConnection();
    if (!hasInternet) {
      emit(ChangePasswordErrorState(errorMessage: CustomStrings.no_internet));
      return;
    }

    try {
      final QueryResult<Object?> result = await Repository.client.mutate(
        MutationOptions(
          document: gql(ChangePasswordQuery.setChangePasswordQuery(
            event.otp,
            event.newPassword,
            event.confirmNewPassword,
          )),
        ),
      );

      if (result.hasException) {
        String errorMessage = result.exception?.graphqlErrors.isNotEmpty == true
            ? result.exception!.graphqlErrors[0].message
            : "Something went wrong";

        emit(ChangePasswordErrorState(errorMessage: errorMessage));
        printDebug(">>> CHANGE PASSWORD ERROR: $errorMessage");
      } else if (result.data != null && result.data!.isNotEmpty) {
        ChangePasswordModel changePasswordModel =
            ChangePasswordModel.fromJson(result.data!);
        emit(ChangePasswordSuccessState(
            changePasswordModel: changePasswordModel));
        printDebug(">>> CHANGE PASSWORD SUCCESS");
      } else {
        emit(ChangePasswordErrorState(
            errorMessage: "Invalid response from server"));
        printDebug(">>> CHANGE PASSWORD ERROR: Invalid response");
      }
    } catch (e) {
      emit(ChangePasswordErrorState(errorMessage: "Exception: $e"));
      printDebug(">>> CHANGE PASSWORD EXCEPTION: $e");
    }
  }
}
