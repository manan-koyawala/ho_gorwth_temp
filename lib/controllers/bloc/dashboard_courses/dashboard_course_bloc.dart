import 'package:graphql_flutter/graphql_flutter.dart';
import 'package:udemy_x_ho_growth/utilities/package_export.dart';
import 'package:udemy_x_ho_growth/utilities/custom/common_logic.dart';
import 'package:udemy_x_ho_growth/graphql_queries/dashboard_course_query.dart';
import 'package:udemy_x_ho_growth/controllers/bloc/dashboard_courses/dashboard_course_event.dart';
import 'package:udemy_x_ho_growth/controllers/bloc/dashboard_courses/dashboard_course_state.dart';

class DashboardCourseBloc
    extends Bloc<DashboardCourseEvent, DashboardCourseState> {
  DashboardCourseBloc() : super(DashboardCoursesInitialState()) {
    on<DashboardCourseLoadEvent>(_loadCourses);
  }

  _loadCourses(DashboardCourseLoadEvent event,
      Emitter<DashboardCourseState> emit) async {
    emit(DashboardCoursesLoadingState());
    await CommonLogic.isConnection().then((hasInternet) async {
      printDebug(">>> DASHBOARD COURSE API STARTED...");
      if (hasInternet) {
        late QueryResult<Object?> result;
        try {
          result = await Repository.client.query(QueryOptions(
              document: gql(DashboardCourseQuery.getDashboardCourseQuery())));

          if (result.hasException) {
            emit(DashboardCoursesErrorState(
                errorMessage:
                    result.exception!.graphqlErrors[0].message.toString()));
            printDebug(
                ">>> DASHBOARD COURSE ERROR : ${result.exception!.graphqlErrors[0].message.toString()}");
          } else {
            DashboardCoursesModel model =
                DashboardCoursesModel.fromJson(result.data!);
            emit(DashboardCoursesLoadedState(dashboardCoursesModel: model));
            printDebug(">>> ${model.getPublicCourses?.records?.length}");
          }
        } catch (e) {
          emit(DashboardCoursesErrorState(
              errorMessage: CustomStrings.something_went_wrong));
          printDebug(">>> DASHBOARD COURSE EXCEPTION : ${e.toString()}");
          // printDebug(
          //     ">>> DASHBOARD COURSE EXCEPTION : ${result.exception!.graphqlErrors[0].message.toString()}");
        }
      } else {
        emit(DashboardCourseNoInternetState());
      }
    });
  }
}
