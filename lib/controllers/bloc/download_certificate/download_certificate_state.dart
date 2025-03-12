import 'package:udemy_x_ho_growth/utilities/package_export.dart';
import 'package:udemy_x_ho_growth/models/download_certificate_model.dart';

@immutable
sealed class DownloadCertificateState {}

final class DownloadCertificateInitialState extends DownloadCertificateState {}

final class DownloadCertificateLoadingState extends DownloadCertificateState {}

final class DownloadCertificateLoadedState extends DownloadCertificateState {
  final DownloadCertificateModel downloadCertificateModel;

  DownloadCertificateLoadedState({required this.downloadCertificateModel});
}

final class DownloadCertificateErrorState extends DownloadCertificateState {
  final String errorMessage;

  DownloadCertificateErrorState({required this.errorMessage});
}

final class DownloadCertificateNoInternetState
    extends DownloadCertificateState {}
