import 'package:graphql_flutter/graphql_flutter.dart';
import 'package:udemy_x_ho_growth/utilities/package_export.dart';
import 'package:udemy_x_ho_growth/graphql_queries/submit_quiz_query.dart';
import 'package:udemy_x_ho_growth/controllers/bloc/submit_quiz/submit_quiz_event.dart';
import 'package:udemy_x_ho_growth/controllers/bloc/submit_quiz/submit_quiz_state.dart';

class SubmitQuizBloc extends Bloc<SubmitQuizEvent, SubmitQuizState> {
  SubmitQuizBloc() : super(SubmitQuizInitialState()) {
    on<SubmitQuizLoadEvent>(_submitQuiz);
  }

  _submitQuiz(SubmitQuizLoadEvent event, Emitter<SubmitQuizState> emit) async {
    emit(SubmitQuizLoadingState());

    await CommonLogic.isConnection().then((hasInternet) async {
      if (hasInternet) {
        try {
          QueryResult<Object?> result =
              await Repository.client.query(QueryOptions(
                  document: gql(SubmitQuizQuery.getSubmitQuizQuery(
            event.submitQuizModel,
            event.questionAnswers,
            event.isQuizSubmit,
            event.isStart,
          ))));

          if (result.hasException) {
            // if (result.exception!.graphqlErrors.isNotEmpty) {
            //   printDebug(
            //       ">>> GRAPHQL ERROR: ${result.exception!.graphqlErrors[0].message}");
            //   emit(SubmitQuizErrorState(
            //       errorMessage: result.exception!.graphqlErrors[0].message));
            // } else if (result.exception!.linkException != null) {
            //   printDebug(
            //       ">>> NETWORK ERROR: ${result.exception!.linkException.toString()}");
            //   emit(SubmitQuizErrorState(
            //       errorMessage:
            //           "Network error: ${result.exception!.linkException.toString()}"));
            // }
            printDebug(
                ">>> SUBMIT QUIZ ERROR : ${result.exception!.graphqlErrors[0].message.toString()}");
            emit(SubmitQuizErrorState(
                errorMessage:
                    result.exception!.graphqlErrors[0].message.toString()));
          } else {
            emit(SubmitQuizLoadedState());
            printDebug(">>> SUBMIT QUIZ SUCCESS");
          }
        } catch (e, stacktrace) {
          emit(SubmitQuizErrorState(
              errorMessage: CustomStrings.something_went_wrong));
          printDebug(
              ">>> SUBMIT QUIZ EXCEPTION ${e.toString()} stacktrace ${stacktrace.toString()}");
        }
      } else {
        emit(SubmitQuizErrorState(errorMessage: CustomStrings.no_internet));
      }
    });
  }
}
