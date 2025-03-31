import 'package:graphql_flutter/graphql_flutter.dart';
import 'package:udemy_x_ho_growth/controllers/bloc/send-Email-Otp/send_email_otp_event.dart';
import 'package:udemy_x_ho_growth/controllers/bloc/send-Email-Otp/send_email_otp_state.dart';

import 'package:udemy_x_ho_growth/graphql_queries/send_email_otp_query.dart';
import 'package:udemy_x_ho_growth/models/send_email_otp_model.dart';
import 'package:udemy_x_ho_growth/repository/ho_growth_repo.dart';
import 'package:udemy_x_ho_growth/utilities/PackageConstants.dart';
import 'package:udemy_x_ho_growth/utilities/custom/common_logic.dart';
import 'package:udemy_x_ho_growth/utilities/custom/custom_strings.dart';
import 'package:udemy_x_ho_growth/utilities/package_export.dart';

class SendEmailOtpBloc extends Bloc<SendEmailOtpEvent, SendEmailOtpState> {
  SendEmailOtpBloc() : super(SendEmailOtpInitialState()) {
    on<SendEmailOtpSubmitEvent>(_sendEmailOtp);
  }

  _sendEmailOtp(
      SendEmailOtpSubmitEvent event, Emitter<SendEmailOtpState> emit) async {
    emit(SendEmailOtpLoadingState());

    await CommonLogic.isConnection().then((hasInternet) async {
      if (hasInternet) {
        try {
          late QueryResult<Object?> result;

          result = await Repository.client.mutate(
            MutationOptions(
              document:
                  gql(SendEmailOtpQuery.getSendEmailOtpQuery(event.email)),
            ),
          );

          if (result.hasException) {
            emit(SendEmailOtpErrorState(
                errorMessage:
                    result.exception!.graphqlErrors[0].message.toString()));
            printDebug(
                ">>> SEND EMAIL OTP ERROR: ${result.exception!.graphqlErrors[0].message.toString()}");
          } else if (result.data != null && result.data!.isNotEmpty) {
            printDebug(">>> Raw response: ${result.data}");

            SendEmailOtpModel sendEmailOtpModel =
                SendEmailOtpModel.fromJson(result.data!);

            emit(
                SendEmailOtpSuccessState(sendEmailOtpModel: sendEmailOtpModel));

            printDebug(
                ">>> SEND EMAIL OTP SUCCESS: ${sendEmailOtpModel.sendEmailOtp}");
          } else {
            emit(SendEmailOtpErrorState(
                errorMessage: "Empty or invalid response"));
            printDebug(">>> SEND EMAIL OTP ERROR: Empty or invalid response");
          }
        } catch (e) {
          emit(SendEmailOtpErrorState(errorMessage: "Exception: $e"));
          printDebug(">>> SEND EMAIL OTP EXCEPTION: $e");
        }
      } else {
        emit(SendEmailOtpErrorState(errorMessage: CustomStrings.no_internet));
      }
    });
  }
}
