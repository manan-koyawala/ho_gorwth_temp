import 'package:graphql_flutter/graphql_flutter.dart';
import 'package:udemy_x_ho_growth/utilities/package_export.dart';
import 'package:udemy_x_ho_growth/models/update_course_progress_model.dart';
import 'package:udemy_x_ho_growth/graphql_queries/update_course_progress_query.dart';
import 'package:udemy_x_ho_growth/controllers/bloc/update_course_progress/update_course_progress_event.dart';
import 'package:udemy_x_ho_growth/controllers/bloc/update_course_progress/update_course_progress_state.dart';

class UpdateCourseProgressBloc
    extends Bloc<UpdateCourseProgressEvent, UpdateCourseProgressState> {
  UpdateCourseProgressBloc() : super(UpdateCourseProgressInitialState()) {
    on<UpdateCourseProgressLoadEvent>(_updateCourseProgress);
  }

  _updateCourseProgress(UpdateCourseProgressLoadEvent event,
      Emitter<UpdateCourseProgressState> emit) async {
    emit(UpdateCourseProgressLoadingState());

    await CommonLogic.isConnection().then((hasInternet) async {
      if (hasInternet) {
        try {
          QueryResult<Object?> result = await Repository.client.query(
              QueryOptions(
                  document: gql(
                      UpdateCourseProgressQuery.getUpdateCourseProgressQuery(
                          event.courseId, event.sectionId, event.lessonId))));

          if (result.hasException) {
            printDebug(
                ">>> UPDATE COURSE PROGRESS ERROR : ${result.exception!.graphqlErrors[0].message.toString()}");
            emit(UpdateCourseProgressErrorState(
                errorMessage:
                    result.exception!.graphqlErrors[0].message.toString()));
          } else {
            UpdateCourseProgressModel updateCourseProgressModel =
                UpdateCourseProgressModel.fromJson(result.data!);
            emit(UpdateCourseProgressLoadedState(
                updateCourseProgressModel: updateCourseProgressModel));
            printDebug(">>> UPDATE COURSE PROGRESS SUCCESS");
          }
        } catch (e, stacktrace) {
          emit(UpdateCourseProgressErrorState(
              errorMessage: CustomStrings.something_went_wrong));
          printDebug(
              ">>> UPDATE COURSE PROGRESS EXCEPTION ${e.toString()} stacktrace ${stacktrace.toString()}");
        }
      } else {
        emit(UpdateCourseProgressErrorState(
            errorMessage: CustomStrings.no_internet));
      }
    });
  }
}
