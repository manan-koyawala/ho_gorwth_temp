import 'package:graphql_flutter/graphql_flutter.dart';
import 'package:udemy_x_ho_growth/models/my_course_model.dart';
import 'package:udemy_x_ho_growth/utilities/package_export.dart';
import 'package:udemy_x_ho_growth/graphql_queries/my_courses_query.dart';
import 'package:udemy_x_ho_growth/controllers/bloc/my_course/my_course_event.dart';
import 'package:udemy_x_ho_growth/controllers/bloc/my_course/my_course_state.dart';

class MyCourseBloc extends Bloc<MyCourseEvent, MyCourseState> {
  MyCourseBloc() : super(MyCourseInitialState()) {
    on<MyCourseLoadEvent>(_loadMyCourses);
  }

  _loadMyCourses(MyCourseLoadEvent event, Emitter<MyCourseState> emit) async {
    emit(MyCourseLoadingState(
        callingFromDetailsPage: event.callingFromDetailsPage));

    await CommonLogic.isConnection().then((hasInternet) async {
      printDebug(">>> MY COURSE API STARTED...");
      if (hasInternet) {
        late QueryResult<Object?> result;
        try {
          result = await Repository.client.query(
              QueryOptions(document: gql(MyCoursesQuery.getMyCoursesQuery())));

          if (result.hasException) {
            emit(MyCourseErrorState(
                errorMessage:
                    result.exception!.graphqlErrors[0].message.toString()));
            printDebug(
                ">>> MY COURSE ERROR : ${result.exception!.graphqlErrors[0].message.toString()}");
          } else {
            printDebug(">>> MY COURSE GOT THE DATA");
            MyCourseModel model = MyCourseModel.fromJson(result.data!);

            emit(MyCourseLoadedState(myCourseModel: model));
          }
        } catch (e) {
          emit(MyCourseErrorState(
              errorMessage: CustomStrings.something_went_wrong));
          printDebug(">>> MY COURSE EXCEPTION : ${e.toString()}");
        }
      } else {
        emit(MyCourseNoInternetState());
      }
    });
  }
}
