import 'dart:io';
import 'package:dio/dio.dart';
import 'package:path_provider/path_provider.dart';
import 'package:syncfusion_flutter_core/theme.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:syncfusion_flutter_pdfviewer/pdfviewer.dart';
import 'package:udemy_x_ho_growth/utilities/package_export.dart';

class ReadDocumentScreen extends StatelessWidget with text_with_button, utils {
  const ReadDocumentScreen(
      {super.key,
      required this.contentUrl,
      required this.courseName,
      required this.lessonName});

  final String contentUrl;
  final String courseName;
  final String lessonName;

  Future<void> downloadFile(String contentUrl, String fileName) async {
    try {
      // Request permission
      PermissionStatus permission =
          await Permission.manageExternalStorage.request();
      if (!permission.isGranted) {
        toast(CustomStrings.permission_desined);
        return;
      }

      Directory _directory;

      if (Platform.isAndroid) {
        _directory = Directory("/storage/emulated/0/HoGrowth Document");
      } else {
        _directory = await getApplicationDocumentsDirectory();
      }

      await _directory.create(recursive: true);

      final String filePath = '${_directory.path}/$fileName.pdf';

      await Dio().download(contentUrl, filePath);

      toast(CustomStrings.document_downloaded);
    } catch (e) {
      toast(CustomStrings.err_document_downloaded);
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return SafeArea(
      child: Column(
        children: [
          CustomAppBar(
            showBack: true,
            downloadDocument: () {
              downloadFile(contentUrl, "${courseName}_$lessonName");
            },
          ),
          Expanded(
            child: SfPdfViewerTheme(
              data: SfPdfViewerThemeData(
                  backgroundColor: theme.canvasColor,
                  scrollHeadStyle: PdfScrollHeadStyle(
                      backgroundColor: theme.canvasColor,
                      pageNumberTextStyle: TextStyle(color: theme.cardColor))),
              child: SfPdfViewer.network(
                contentUrl,
                enableDoubleTapZooming: true,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
