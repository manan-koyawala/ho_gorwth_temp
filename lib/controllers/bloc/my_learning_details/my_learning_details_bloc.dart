import 'package:graphql_flutter/graphql_flutter.dart';
import 'package:udemy_x_ho_growth/utilities/package_export.dart';
import 'package:udemy_x_ho_growth/models/my_course_details_model.dart';
import 'package:udemy_x_ho_growth/graphql_queries/my_course_details_query.dart';
import 'package:udemy_x_ho_growth/controllers/bloc/my_learning_details/my_learning_details_event.dart';
import 'package:udemy_x_ho_growth/controllers/bloc/my_learning_details/my_learning_details_state.dart';

class MyCourseDetailsBloc
    extends Bloc<MyCourseDetailsEvent, MyCourseDetailsState> {
  MyCourseDetailsBloc() : super(MyCourseDetailsInitialState()) {
    on<MyCourseDetailsLoadEvent>(_loadMyCourseDetails);
  }

  _loadMyCourseDetails(MyCourseDetailsLoadEvent event,
      Emitter<MyCourseDetailsState> emit) async {
    emit(MyCourseDetailsLoadingState());
    printDebug(">>> TT 1");
    await CommonLogic.isConnection().then((hasInternet) async {
      if (hasInternet) {
        printDebug(">>> TT 2");
        try {
          printDebug(">>> TT 3");
          printDebug(">>>MY COURSE DETAILS id ${event.course_id}");
          QueryResult<Object?> result = await Repository.client.query(
              QueryOptions(
                  document: gql(MyCourseDetailsQuery.getMyLearningDetailsQuery(
                      event.course_id))));
          printDebug(">>> TT 4");

          if (result.hasException) {
            printDebug(">>> TT 5");
            printDebug(
                ">>>MY COURSE DETAILS ERROR : ${result.exception!.graphqlErrors[0].message.toString()}");
            emit(MyCourseDetailsErrorState(
                errorMessage:
                    result.exception!.graphqlErrors[0].message.toString()));

            printDebug(">>> TT 6");
          } else {
            printDebug(">>> TT 7");
            MyCourseDetailsModel myCourseDetailsModel =
                MyCourseDetailsModel.fromJson(result.data!);
            emit(MyCourseDetailsLoadedState(
                myCourseDetailsModel: myCourseDetailsModel));

            printDebug(">>> TT 8");
          }
        } catch (e, stacktrace) {
          emit(MyCourseDetailsErrorState(
              errorMessage: CustomStrings.something_went_wrong));
          printDebug(
              ">>>MY course detail error ${e.toString()} stacktrace ${stacktrace.toString()}");
        }
      } else {
        printDebug(">>> TT 10");
        emit(MyCourseDetailsNoInternetState());
      }
    });
  }
}
