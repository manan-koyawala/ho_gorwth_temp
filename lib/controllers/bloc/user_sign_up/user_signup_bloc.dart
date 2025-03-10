import 'package:graphql_flutter/graphql_flutter.dart';
import 'package:udemy_x_ho_growth/controllers/bloc/user_sign_up/user_signup_event.dart';
import 'package:udemy_x_ho_growth/controllers/bloc/user_sign_up/user_signup_state.dart';
import 'package:udemy_x_ho_growth/graphql_queries/user_signup_query.dart';
import 'package:udemy_x_ho_growth/models/user_sign_up_model.dart';
import 'package:udemy_x_ho_growth/utilities/package_export.dart';
import 'package:udemy_x_ho_growth/utilities/custom/common_logic.dart';

class UserSignupBloc extends Bloc<UserSignupEvent, UserSignupState> {
  UserSignupBloc() : super(UserSignupInitialState()) {
    on<UserSignupSubmitEvent>(_signupUser);
  }

  _signupUser(
      UserSignupSubmitEvent event, Emitter<UserSignupState> emit) async {
    emit(UserSignupLoadingState());
    await CommonLogic.isConnection().then((hasInternet) async {
      if (hasInternet) {
        late QueryResult<Object?> result;
        try {
          result = await Repository.client.mutate(MutationOptions(
              document: gql(UserSignupQuery.getUserSignupQuery(
                  event.name,
                  event.email,
                  event.mobileNo,
                  event.password,
                  event.confirmPassword))));

          if (result.hasException) {
            emit(UserSignupErrorState(
                errorMessage:
                    result.exception!.graphqlErrors[0].message.toString()));
            printDebug(
                ">>> USER SIGNUP ERROR : ${result.exception!.graphqlErrors[0].message.toString()}");
          } else {
            UserSignupModel userSignupModel =
                UserSignupModel.fromJson(result.data!);
            emit(UserSignupSuccessState(userSignupModel: userSignupModel));
            printDebug(
                ">>> USER SIGNUP SUCCESS ${userSignupModel.signupUser?.access_token}");
          }
        } catch (e) {
          emit(UserSignupErrorState(
              errorMessage:
                  result.exception!.graphqlErrors[0].message.toString()));
          printDebug(
              ">>> USER SIGNUP EXCEPTION : ${result.exception!.graphqlErrors[0].message.toString()}");
        }
      } else {
        emit(UserSignupErrorState(errorMessage: CustomStrings.no_internet));
      }
    });
  }
}
