import 'package:flutter/material.dart';
import 'package:syncfusion_flutter_pdfviewer/pdfviewer.dart';

class Test extends StatelessWidget {
  const Test(
      {super.key,
      required this.contentUrl,
      required this.courseName,
      required this.lessonName});

  final String contentUrl;
  final String courseName;
  final String lessonName;
  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final GlobalKey<SfPdfViewerState> _pdfViewerKey = GlobalKey();
    return Scaffold(
      backgroundColor: theme.canvasColor,
      body: Placeholder(),
    );
  }
}
