import 'package:graphql_flutter/graphql_flutter.dart';
import 'package:udemy_x_ho_growth/utilities/package_export.dart';
import 'package:udemy_x_ho_growth/models/course_details_model.dart';
import 'package:udemy_x_ho_growth/graphql_queries/course_details_query.dart';
import 'package:udemy_x_ho_growth/controllers/bloc/course_detail/course_details_event.dart';
import 'package:udemy_x_ho_growth/controllers/bloc/course_detail/course_details_state.dart';

class CourseDetailsBloc extends Bloc<CourseDetailsEvent, CourseDetailsState> {
  CourseDetailsBloc() : super(CourseDetailsInitialState()) {
    on<CourseDetailsLoadEvent>(_loadCourseDetails);
  }

  _loadCourseDetails(
      CourseDetailsLoadEvent event, Emitter<CourseDetailsState> emit) async {
    emit(CourseDetailsLoadingState());
    printDebug(">>> TT 1");
    await CommonLogic.isConnection().then((hasInternet) async {
      if (hasInternet) {
        printDebug(">>> TT 2");
        try {
          printDebug(">>> TT 3");
          printDebug(">>> id ${event.course_id}");
          QueryResult<Object?> result = await Repository.client.query(
              QueryOptions(
                  document: gql(CourseDetailsQuery.getCourseDetailQuery(
                      event.course_id))));
          printDebug(">>> TT 4");

          if (result.hasException) {
            printDebug(">>> TT 5");
            printDebug(
                ">>> COURSE DETAILS ERROR : ${result.exception!.graphqlErrors[0].message.toString()}");
            emit(CourseDetailsErrorState(
                errorMessage:
                    result.exception!.graphqlErrors[0].message.toString()));

            printDebug(">>> TT 6");
          } else {
            printDebug(">>> TT 7");
            CourseDetailsModel courseDetailsModel =
                CourseDetailsModel.fromJson(result.data!);
            emit(CourseDetailsLoadedState(
                courseDetailsModel: courseDetailsModel));
            printDebug(
                ">>> COURSE DETAILS SUCCESS ${courseDetailsModel.getPublicCourseById!.name}");
            printDebug(">>> TT 8");
          }
        } catch (e, stacktrace) {
          emit(CourseDetailsErrorState(
              errorMessage: CustomStrings.something_went_wrong));
          printDebug(
              ">>> course detail error ${e.toString()} stacktrace ${stacktrace.toString()}");
        }
      } else {
        printDebug(">>> TT 10");
        emit(CourseDetailsErrorState(errorMessage: CustomStrings.no_internet));
      }
    });
  }
}
