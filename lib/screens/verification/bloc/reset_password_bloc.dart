import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:graphql_flutter/graphql_flutter.dart';
import 'reset_password_event.dart';
import 'reset_password_state.dart';

const String resetPasswordMutation = r'''
mutation ResetForgotPassword($key: String!, $newPassword: String!, $confirmNewPassword: String!) {
  resetForgotPassword(
    resetForgotPasswordInput: {
      resetPasswordKey: $key
      newPassword: $newPassword
      confirmNewPassword: $confirmNewPassword
    }
  )
}
''';

class ResetPasswordBloc extends Bloc<ResetPasswordEvent, ResetPasswordState> {
  final GraphQLClient graphQLClient;

  ResetPasswordBloc({required this.graphQLClient})
      : super(ResetPasswordInitial()) {
    on<ResetPasswordRequested>(_onResetPassword);
  }

  Future<void> _onResetPassword(
    ResetPasswordRequested event,
    Emitter<ResetPasswordState> emit,
  ) async {
    emit(ResetPasswordLoading());

    try {
      final MutationOptions options = MutationOptions(
        document: gql(resetPasswordMutation),
        variables: {
          "key": event.resetKey,
          "newPassword": event.newPassword,
          "confirmNewPassword": event.confirmNewPassword,
        },
      );

      final QueryResult result = await graphQLClient.mutate(options);

      if (result.hasException) {
        emit(ResetPasswordFailure(result.exception.toString()));
      } else {
        emit(ResetPasswordSuccess("Password reset successful"));
      }
    } catch (e) {
      emit(ResetPasswordFailure(e.toString()));
    }
  }
}
