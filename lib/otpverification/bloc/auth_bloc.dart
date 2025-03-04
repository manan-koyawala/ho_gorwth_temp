import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:udemy_x_ho_growth/Sign-up/bloc/graphql_client.dart';
import 'auth_event.dart';
import 'auth_state.dart';

class AuthBloc extends Bloc<AuthEvent, AuthState> {
  AuthBloc() : super(AuthInitial()) {
    on<VerifyOtpEvent>(_verifyOtp);
  }

  Future<void> _verifyOtp(VerifyOtpEvent event, Emitter<AuthState> emit) async {
    emit(AuthLoading());

    const String verifyOtpMutation = """
      mutation VerifyOtp(\$otp: String!) {
        newStudentverification(studentRegisterVerificationInput: { otp: \$otp }) {
          access_token
          message
          is_success
          user {
            id
            fullName
            email
            isVerified
          }
        }
      }
    """;

    final variables = {"otp": event.otp};

    try {
      final result = await GraphQLService()
          .mutate(verifyOtpMutation, variables: variables);

      if (result.hasException) {
        emit(AuthFailure(error: result.exception.toString()));
      } else {
        final data = result.data?['newStudentverification'];
        if (data != null && data['is_success'] == true) {
          emit(AuthSuccess(message: data['message']));
        } else {
          emit(AuthFailure(
              error: data?['message'] ?? "OTP verification failed"));
        }
      }
    } catch (e) {
      emit(AuthFailure(error: "Something went wrong. Please try again."));
    }
  }
}
