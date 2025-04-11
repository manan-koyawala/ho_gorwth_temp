import 'package:graphql_flutter/graphql_flutter.dart';
import 'package:udemy_x_ho_growth/utilities/package_export.dart';
import 'package:udemy_x_ho_growth/models/get_quiz_result_model.dart';
import 'package:udemy_x_ho_growth/graphql_queries/get_quiz_result_query.dart';
import 'package:udemy_x_ho_growth/controllers/bloc/get_quiz_result/get_quiz_result_event.dart';
import 'package:udemy_x_ho_growth/controllers/bloc/get_quiz_result/get_quiz_result_state.dart';

class GetQuizResultBloc extends Bloc<GetQuizResultEvent, GetQuizResultState> {
  GetQuizResultBloc() : super(GetQuizResultInitialState()) {
    on<GetQuizResultLoadEvent>(_getQuizResult);
  }

  _getQuizResult(
      GetQuizResultLoadEvent event, Emitter<GetQuizResultState> emit) async {
    emit(GetQuizResultLoadingState());

    await Future.delayed(Duration(seconds: 1));

    await CommonLogic.isConnection().then((hasInternet) async {
      if (hasInternet) {
        try {
          QueryResult<Object?> result =
              await Repository.client.query(QueryOptions(
                  document: gql(GetQuizResultQuery.getGetQuizResultQuery(
            event.courseId,
            event.sectionId,
            event.lessonId,
            event.quizId,
          ))));

          if (result.hasException) {
            printDebug(
                ">>> GET QUIZ RESULT ERROR : ${result.exception!.graphqlErrors[0].message.toString()}");
            emit(GetQuizResultErrorState(
                errorMessage:
                    result.exception!.graphqlErrors[0].message.toString()));
          } else {
            GetQuizResultModel quizResultModel =
                GetQuizResultModel.fromJson(result.data!);
            emit(GetQuizResultLoadedState(quizResultModel: quizResultModel));
            printDebug(">>> GET QUIZ RESULT SUCCESS");
          }
        } catch (e, stacktrace) {
          emit(GetQuizResultErrorState(
              errorMessage: CustomStrings.something_went_wrong));
          printDebug(
              ">>> GET QUIZ RESULT EXCEPTION ${e.toString()} stacktrace ${stacktrace.toString()}");
        }
      } else {
        emit(GetQuizResultErrorState(errorMessage: CustomStrings.no_internet));
      }
    });
  }
}
