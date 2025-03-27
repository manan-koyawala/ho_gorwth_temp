import 'package:graphql_flutter/graphql_flutter.dart';
import 'package:udemy_x_ho_growth/utilities/package_export.dart';
import 'package:udemy_x_ho_growth/graphql_queries/enroll_free_course_query.dart';
import 'package:udemy_x_ho_growth/controllers/bloc/enroll_free_course/enroll_free_course_event.dart';
import 'package:udemy_x_ho_growth/controllers/bloc/enroll_free_course/enroll_free_course_state.dart';

class EnrollFreeCourseBloc
    extends Bloc<EnrollFreeCourseEvent, EnrollFreeCourseState> {
  EnrollFreeCourseBloc() : super(EnrollFreeCourseInitialState()) {
    on<EnrollFreeCourseLoadEvent>(_EnrollFreeCourse);
  }

  _EnrollFreeCourse(EnrollFreeCourseLoadEvent event,
      Emitter<EnrollFreeCourseState> emit) async {
    emit(EnrollFreeCourseLoadingState());

    await CommonLogic.isConnection().then((hasInternet) async {
      if (hasInternet) {
        try {
          QueryResult<Object?> result = await Repository.client.query(
              QueryOptions(
                  document: gql(EnrollFreeCourseQuery.getEnrollFreeCourseQuery(
                      event.courseId, event.countryId, event.stateId))));

          if (result.hasException) {
            printDebug(
                ">>> ENROLL FREE COURSE ERROR : ${result.exception!.graphqlErrors[0].message.toString()}");
            emit(EnrollFreeCourseErrorState(
                errorMessage:
                    result.exception!.graphqlErrors[0].message.toString()));
          } else {
            emit(EnrollFreeCourseLoadedState());
            printDebug(">>> ENROLL FREE COURSE SUCCESS ");
          }
        } catch (e, stacktrace) {
          emit(EnrollFreeCourseErrorState(
              errorMessage: CustomStrings.something_went_wrong));
          printDebug(
              ">>> ENROLL FREE COURSE EXCEPTION ${e.toString()} stacktrace ${stacktrace.toString()}");
        }
      } else {
        emit(EnrollFreeCourseErrorState(
            errorMessage: CustomStrings.no_internet));
      }
    });
  }
}
