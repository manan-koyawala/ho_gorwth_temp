import 'package:flutter/cupertino.dart';

@immutable
sealed class MyCourseEvent {}

final class MyCourseLoadEvent extends MyCourseEvent {
  final bool callingFromDetailsPage;

  MyCourseLoadEvent({required this.callingFromDetailsPage});
}

final class MyCourseDownloadCertificateEvent extends MyCourseEvent {
  final String course_id;

  MyCourseDownloadCertificateEvent({required this.course_id});
}
