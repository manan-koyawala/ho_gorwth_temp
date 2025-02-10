import 'package:flutter_inappwebview/flutter_inappwebview.dart';
import 'package:udemy_x_ho_growth/utilities/package_export.dart';

class WebView extends StatelessWidget with text_with_button, utils {
  const WebView({super.key, required this.url, required this.title});

  final String url;
  final String title;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
      backgroundColor: theme.canvasColor,
      body: SafeArea(
        child: Column(
          children: [
            CustomAppBar(
              showBack: true,
              title: title,
            ),
            Expanded(
              child: InAppWebView(
                initialUrlRequest: URLRequest(
                  url: WebUri.uri(Uri.parse(url)),
                ),
                onWebViewCreated: (InAppWebViewController controller) {},
                onProgressChanged: (controller, progress) async {},
              ),
            )
          ],
        ),
      ),
    );
  }
}
