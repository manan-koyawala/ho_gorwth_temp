import 'package:graphql_flutter/graphql_flutter.dart';
import 'package:udemy_x_ho_growth/controllers/bloc/social-Login/socail_login_state.dart';
import 'package:udemy_x_ho_growth/controllers/bloc/social-Login/social_login_event.dart';
import 'package:udemy_x_ho_growth/models/GoogleSignInModel.dart';
import 'package:udemy_x_ho_growth/utilities/package_export.dart';
import 'package:udemy_x_ho_growth/utilities/custom/common_logic.dart';
import 'package:udemy_x_ho_growth/graphql_queries/sign_in_social_account_query.dart';

class SocialLoginBloc extends Bloc<SocialLoginEvent, SocialLoginState> {
  SocialLoginBloc() : super(SocialLoginInitial()) {
    on<SendGoogleApiData>(_loginWithGoogle);
  }

  Future<void> _loginWithGoogle(
      SendGoogleApiData event, Emitter<SocialLoginState> emit) async {
    debugPrint(
        ">>> LOGIN EVENT RECEIVED: ${event.emailId}, ${event.name}, ${event.signInType}");

    emit(SocialLoginLoading());

    bool hasInternet = await CommonLogic.isConnection();
    debugPrint(">>> INTERNET CHECK: $hasInternet");
    if (!hasInternet) {
      emit(SocialLoginError(errorMessage: CustomStrings.no_internet));
      return;
    }

    try {
      debugPrint(">>> CALLING GRAPHQL MUTATION");
      final QueryResult<Object?> result = await Repository.client.mutate(
        MutationOptions(
          document: gql(SignInSocialAccountQuery.socialLoginQuery(
            event.emailId,
            event.name,
            event.signInType,
          )),
        ),
      );

      debugPrint(">>> GraphQL Response: ${result.data}");

      if (result.hasException) {
        debugPrint(">>> GRAPHQL ERROR: ${result.exception.toString()}");
        final String errorMessage =
            result.exception?.graphqlErrors.isNotEmpty == true
                ? result.exception!.graphqlErrors[0].message
                : CustomStrings.errorMsg;

        emit(SocialLoginError(errorMessage: errorMessage));
        return;
      }

      if (result.data == null) {
        debugPrint(">>> RESPONSE DATA IS NULL");
        emit(SocialLoginError(errorMessage: CustomStrings.errorMsg));
        return;
      }

      GoogleSignInModel googleSignInModel =
          GoogleSignInModel.fromJson(result.data!);

      debugPrint(
          ">>> SUCCESS! Token: ${googleSignInModel.googleUser?.accessToken}");

      // Store token if available
      if (googleSignInModel.googleUser?.accessToken.isNotEmpty == true) {
        CommonSharedPreferences.setUserToken(
            googleSignInModel.googleUser!.accessToken);
        debugPrint(
            " Token Saved: ${googleSignInModel.googleUser!.accessToken}");
      } else {
        debugPrint("⚠️ Token is missing in API response!");
      }

      emit(SocialLoginSuccess(googleSignInModel: googleSignInModel));
    } catch (e) {
      debugPrint(">>> EXCEPTION: ${e.toString()}");
      emit(SocialLoginError(errorMessage: CustomStrings.errorMsg));
    }
  }
}
