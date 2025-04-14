import 'dart:io';
import 'dart:convert';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:path_provider/path_provider.dart';
import 'package:udemy_x_ho_growth/utilities/package_export.dart';
import 'package:udemy_x_ho_growth/controllers/bloc/download_certificate/download_certificate_bloc.dart';
import 'package:udemy_x_ho_growth/controllers/bloc/download_certificate/download_certificate_state.dart';
import 'package:udemy_x_ho_growth/controllers/bloc/download_certificate/download_certificate_event.dart';

class CourseCertificate extends StatelessWidget with text_with_button, utils {
  const CourseCertificate(
      {super.key,
      required this.courseName,
      required this.canDownloadCertificate,
      required this.courseId});

  final bool canDownloadCertificate;
  final String courseId;
  final String courseName;

  onDownloadCertificate(BuildContext context) {
    context
        .read<DownloadCertificateBloc>()
        .add(DownloadCertificateLoadEvent(course_id: courseId));
  }

  convertToPdf(String courseName, String base64Data) async {
    try {
      var bytes = base64Decode(base64Data);

      Directory _directory = Directory("");
      if (Platform.isAndroid) {
        _directory = Directory(CustomStrings.certificate_download_path);
      } else {
        _directory = await getApplicationDocumentsDirectory();
      }

      final exPath = _directory.path;
      printDebug(">>> Saved Path: $exPath");
      await Directory(exPath).create(recursive: true);

      final String path = exPath;
      File file = File('$path/$courseName.pdf');
      await file.writeAsBytes(bytes);
      toast(CustomStrings.certificate_downloaded,
          toastLength: Toast.LENGTH_LONG);
    } catch (e) {
      toast(CustomStrings.err_certificate_download,
          toastLength: Toast.LENGTH_LONG);
      printDebug(">>> Error saving PDF: $e");
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return BlocConsumer<DownloadCertificateBloc, DownloadCertificateState>(
      listener: (context, state) {
        if (state is DownloadCertificateLoadingState) {
          CommonLoader.showLoader();
          printDebug(">>> Loading...");
        } else if (state is DownloadCertificateLoadedState) {
          CommonLoader.dismissLoader();
          printDebug(">>> GOT THE DATA");
          if (state.downloadCertificateModel.downloadCertificate.isNotEmpty) {
            convertToPdf(
                courseName, state.downloadCertificateModel.downloadCertificate);
          } else {
            toast(CustomStrings.something_went_wrong);
            printDebug(">>> EMTPY CERTIFICATE DATA");
          }
        } else if (state is DownloadCertificateNoInternetState) {
          CommonLoader.dismissLoader();
          toast(CustomStrings.no_internet);
        } else if (state is DownloadCertificateErrorState) {
          CommonLoader.dismissLoader();
          toast(CustomStrings.something_went_wrong);
        }
      },
      builder: (context, state) {
        return SafeArea(
            child: Scaffold(
          backgroundColor: theme.canvasColor,
          body: CP(
            h: 16,
            child: Column(
              children: [
                sizeH(5),
                Row(
                  children: [
                    inkWell(
                        onTap: () {
                          Navigation.pop();
                        },
                        child: Icon(
                          Icons.arrow_back,
                          color: theme.cardColor,
                        )),
                    sizeW10(),
                    text(
                        text: "Download Course Certificate",
                        fontSize: 20,
                        textColor: theme.cardColor,
                        fontWeight: 7)
                  ],
                ),
                Expanded(
                    child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Column(
                      children: [
                        Icon(
                          canDownloadCertificate
                              ? Icons.celebration
                              : Icons.lock,
                          size: getScreenHeight(context) * .1,
                          color: theme.hintColor,
                        ),
                        sizeH25(),
                        text(
                            text: canDownloadCertificate
                                ? "Congratulations"
                                : "Please complete the course\n to download certificate",
                            fontSize: 20,
                            textAlign: TextAlign.center,
                            textColor: theme.cardColor)
                      ],
                    ),
                    sizeH25(),
                    canDownloadCertificate
                        ? ThemeButton(
                            onTap: () => onDownloadCertificate(context),
                            label: CustomStrings.download_certificate,
                            borderRadius: 10,
                          )
                        : Container()
                  ],
                ))
              ],
            ),
          ),
        ));
      },
    );
  }
}
