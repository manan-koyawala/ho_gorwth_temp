import 'package:graphql_flutter/graphql_flutter.dart';
import 'package:udemy_x_ho_growth/controllers/bloc/otp_verification.dart/otp_verification_event.dart';
import 'package:udemy_x_ho_growth/controllers/bloc/otp_verification.dart/otp_verification_state.dart';

import 'package:udemy_x_ho_growth/graphql_queries/otp_verification%20query.dart';
import 'package:udemy_x_ho_growth/models/otp_verification_model.dart';
import 'package:udemy_x_ho_growth/models/user_sign_up_model.dart';
import 'package:udemy_x_ho_growth/utilities/package_export.dart';
import 'package:udemy_x_ho_growth/utilities/custom/common_logic.dart';

class OtpVerificationBloc
    extends Bloc<OtpVerificationEvent, OtpVerificationState> {
  OtpVerificationBloc() : super(OtpVerificationInitialState()) {
    on<OtpVerificationSubmitEvent>(_verifyOtp);
  }

  Future<void> _verifyOtp(OtpVerificationSubmitEvent event,
      Emitter<OtpVerificationState> emit) async {
    emit(OtpVerificationLoadingState());

    bool hasInternet = await CommonLogic.isConnection();
    if (!hasInternet) {
      emit(OtpVerificationErrorState(errorMessage: CustomStrings.no_internet));
      return;
    }

    try {
      final QueryResult result = await Repository.client.mutate(
        MutationOptions(
          document:
              gql(OtpVerificationQuery.getOtpVerificationQuery(event.otp)),
        ),
      );

      if (result.hasException) {
        final errorMessage = result.exception?.graphqlErrors.isNotEmpty ?? false
            ? result.exception!.graphqlErrors[0].message
            : "OTP verification failed";
        emit(OtpVerificationErrorState(errorMessage: errorMessage));
        printDebug(">>> OTP VERIFICATION ERROR : $errorMessage");
        return;
      }

      final data = result.data;
      if (data == null) {
        emit(OtpVerificationErrorState(errorMessage: "Invalid response data"));
        printDebug(">>> OTP VERIFICATION ERROR: Data is null");
        return;
      }

      OtpVerificationModel otpVerificationModel =
          OtpVerificationModel.fromJson(data);
      UserSignupModel userSignupModel = UserSignupModel.fromJson(data);

      emit(OtpVerificationSuccessState(
          userSignupModel: userSignupModel,
          otpVerificationModel: otpVerificationModel));

      printDebug(">>> OTP VERIFICATION SUCCESS");
    } catch (e) {
      emit(OtpVerificationErrorState(errorMessage: "Something went wrong"));
      printDebug(">>> OTP VERIFICATION EXCEPTION : ${e.toString()}");
    }
  }
}
