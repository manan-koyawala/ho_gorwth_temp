import 'package:graphql_flutter/graphql_flutter.dart';
import 'package:udemy_x_ho_growth/controllers/bloc/forgotpassword/forgot_password_event.dart';
import 'package:udemy_x_ho_growth/controllers/bloc/forgotpassword/forgot_password_state.dart';
import 'package:udemy_x_ho_growth/graphql_queries/forgot_password_query.dart';
import 'package:udemy_x_ho_growth/models/forgot_password_model.dart';
import 'package:udemy_x_ho_growth/repository/ho_growth_repo.dart';
import 'package:udemy_x_ho_growth/utilities/PackageConstants.dart';
import 'package:udemy_x_ho_growth/utilities/custom/common_logic.dart';
import 'package:udemy_x_ho_growth/utilities/custom/custom_strings.dart';
import 'package:udemy_x_ho_growth/utilities/package_export.dart';

class ForgetPasswordBloc
    extends Bloc<ForgetPasswordEvent, ForgetPasswordState> {
  ForgetPasswordBloc() : super(ForgetPasswordInitialState()) {
    on<ForgetPasswordSubmitEvent>(_forgetPassword);
  }

  _forgetPassword(ForgetPasswordSubmitEvent event,
      Emitter<ForgetPasswordState> emit) async {
    emit(ForgetPasswordLoadingState());

    await CommonLogic.isConnection().then((hasInternet) async {
      if (hasInternet) {
        try {
          late QueryResult<Object?> result;

          result = await Repository.client.mutate(MutationOptions(
              document: gql(
                  ForgetPasswordQuery.getForgetPasswordQuery(event.email))));

          // Check if there was an error in the GraphQL response
          if (result.hasException) {
            emit(ForgetPasswordErrorState(
                errorMessage:
                    result.exception!.graphqlErrors[0].message.toString()));
            printDebug(
                ">>> FORGET PASSWORD ERROR: ${result.exception!.graphqlErrors[0].message.toString()}");
          }
          // Ensure the result data is valid and not null
          else if (result.data != null && result.data!.isNotEmpty) {
            // Log the raw response for debugging
            printDebug(">>> Raw response: ${result.data}");

            // Parse the response into the ForgetPasswordModel
            ForgetPasswordModel forgetPasswordModel =
                ForgetPasswordModel.fromJson(result.data!);

            // Emit success state with the parsed model
            emit(ForgetPasswordSuccessState(
                forgetPasswordModel: forgetPasswordModel));

            // Log success message
            printDebug(
                ">>> FORGET PASSWORD SUCCESS: ${forgetPasswordModel.resetPasswordToken}");
          } else {
            // Handle empty response case
            emit(ForgetPasswordErrorState(
                errorMessage: "Empty or invalid response"));
            printDebug(">>> FORGET PASSWORD ERROR: Empty or invalid response");
          }
        } catch (e) {
          // Catch any exception and emit an error state
          emit(ForgetPasswordErrorState(errorMessage: "Exception: $e"));
          printDebug(">>> FORGET PASSWORD EXCEPTION: $e");
        }
      } else {
        // Handle the case where there is no internet connection
        emit(ForgetPasswordErrorState(errorMessage: CustomStrings.no_internet));
      }
    });
  }
}
