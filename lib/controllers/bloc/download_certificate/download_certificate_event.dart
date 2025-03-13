import 'package:udemy_x_ho_growth/utilities/package_export.dart';

@immutable
sealed class DownloadCertificateEvent {}

final class DownloadCertificateLoadEvent extends DownloadCertificateEvent {
  final String course_id;

  DownloadCertificateLoadEvent({required this.course_id});
}
