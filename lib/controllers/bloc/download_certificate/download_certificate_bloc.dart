import 'package:graphql_flutter/graphql_flutter.dart';
import 'package:udemy_x_ho_growth/utilities/package_export.dart';
import 'package:udemy_x_ho_growth/models/download_certificate_model.dart';
import 'package:udemy_x_ho_growth/graphql_queries/download_certificate_query.dart';
import 'package:udemy_x_ho_growth/controllers/bloc/download_certificate/download_certificate_event.dart';
import 'package:udemy_x_ho_growth/controllers/bloc/download_certificate/download_certificate_state.dart';

class DownloadCertificateBloc
    extends Bloc<DownloadCertificateEvent, DownloadCertificateState> {
  DownloadCertificateBloc() : super(DownloadCertificateInitialState()) {
    on<DownloadCertificateLoadEvent>(_downloadCertificate);
  }

  _downloadCertificate(DownloadCertificateLoadEvent event,
      Emitter<DownloadCertificateState> emit) async {
    emit(DownloadCertificateLoadingState());
    printDebug(">>> TT 1");
    await CommonLogic.isConnection().then((hasInternet) async {
      if (hasInternet) {
        printDebug(">>> TT 2");
        try {
          printDebug(">>> TT 3");
          printDebug(">>> id ${event.course_id}");
          QueryResult<Object?> result = await Repository.client.query(
              QueryOptions(
                  document: gql(
                      DownloadCertificateQuery.getDownloadCertificateQuery(
                          event.course_id))));
          printDebug(">>> TT 4");

          if (result.hasException) {
            printDebug(">>> TT 5");
            printDebug(
                ">>> COURSE DETAILS ERROR : ${result.exception!.graphqlErrors[0].message.toString()}");
            emit(DownloadCertificateErrorState(
                errorMessage:
                    result.exception!.graphqlErrors[0].message.toString()));

            printDebug(">>> TT 6");
          } else {
            printDebug(">>> TT 7");
            DownloadCertificateModel downloadCertificateModel =
                DownloadCertificateModel.fromJson(result.data!);
            emit(DownloadCertificateLoadedState(
                downloadCertificateModel: downloadCertificateModel));
            printDebug(
                ">>> COURSE DETAILS SUCCESS ${downloadCertificateModel}");
            printDebug(">>> TT 8");
          }
        } catch (e, stacktrace) {
          emit(DownloadCertificateErrorState(
              errorMessage: CustomStrings.something_went_wrong));
          printDebug(
              ">>> course detail error ${e.toString()} stacktrace ${stacktrace.toString()}");
        }
      } else {
        printDebug(">>> TT 10");
        emit(DownloadCertificateErrorState(
            errorMessage: CustomStrings.no_internet));
      }
    });
  }
}
