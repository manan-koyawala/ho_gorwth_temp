import 'package:graphql_flutter/graphql_flutter.dart';
import 'package:udemy_x_ho_growth/controllers/bloc/verify%20password/Verify_Password_State.dart';
import 'package:udemy_x_ho_growth/controllers/bloc/verify%20password/verify_password_event.dart';
import 'package:udemy_x_ho_growth/graphql_queries/reset_forgot_password_query.dart';

import 'package:udemy_x_ho_growth/models/Forgot_Verify_Password_Model.dart';

import 'package:udemy_x_ho_growth/utilities/package_export.dart';
import 'package:udemy_x_ho_growth/utilities/custom/common_logic.dart';

class VerifyPasswordBloc
    extends Bloc<VerifyPasswordEvent, VerifyPasswordState> {
  VerifyPasswordBloc() : super(VerifyPasswordInitialState()) {
    on<VerifyForgotPassData>(_verifyPassword);
  }

  Future<void> _verifyPassword(
      VerifyForgotPassData event, Emitter<VerifyPasswordState> emit) async {
    emit(VerifyPasswordLoadingState());

    bool hasInternet = await CommonLogic.isConnection();
    if (!hasInternet) {
      emit(VerifyPasswordErrorState(errorMessage: CustomStrings.no_internet));
      return;
    }

    try {
      final QueryResult<Object?> result = await Repository.client.mutate(
        MutationOptions(
          document: gql(ResetForgotPasswordQuery.setResetForgotPasswordQuery(
            event.otpText,
            event.newPassword,
            event.confirmPassword,
          )),
        ),
      );

      if (result.hasException) {
        String errorMessage = result.exception?.graphqlErrors.isNotEmpty == true
            ? result.exception!.graphqlErrors[0].message
            : "Something went wrong";

        emit(VerifyPasswordErrorState(errorMessage: errorMessage));
        printDebug(">>> VERIFY PASSWORD ERROR: $errorMessage");
      } else if (result.data != null && result.data!.isNotEmpty) {
        ForgotVerifyPasswordModel forgotVerifyPasswordModel =
            ForgotVerifyPasswordModel.fromJson(result.data!);
        emit(VerifyPasswordSuccessState(
            forgotVerifyPasswordModel: forgotVerifyPasswordModel));
        printDebug(">>> VERIFY PASSWORD SUCCESS");
      } else {
        emit(VerifyPasswordErrorState(
            errorMessage: "Invalid response from server"));
        printDebug(">>> VERIFY PASSWORD ERROR: Invalid response");
      }
    } catch (e) {
      emit(VerifyPasswordErrorState(errorMessage: "Exception: $e"));
      printDebug(">>> VERIFY PASSWORD EXCEPTION: $e");
    }
  }
}
