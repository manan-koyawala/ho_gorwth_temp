import 'package:udemy_x_ho_growth/utilities/package_export.dart';

class AboutHoGrowthScreen extends StatelessWidget with text_with_button, utils {
  const AboutHoGrowthScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return SafeArea(
        child: Scaffold(
      backgroundColor: theme.canvasColor,
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            CustomAppBar(
              showBack: true,
              title: CustomStrings.about_ho_growth,
            ),
            sizeH25(),
            SubAccountTile(
                onTap: () {
                  Navigation.pushNamedArgs(webView, {
                    "url": "https://hogrowth.com/terms-condition",
                    "title": CustomStrings.terms_and_conditions,
                  });
                },
                label: CustomStrings.terms_and_conditions),
            SubAccountTile(
                onTap: () {
                  Navigation.pushNamedArgs(webView, {
                    "url": "https://hogrowth.com/privacy-policy",
                    "title": CustomStrings.privacy_policy,
                  });
                },
                label: CustomStrings.privacy_policy),
            SubAccountTile(
                onTap: () {
                  Navigation.pushNamedArgs(webView, {
                    "url": "https://hogrowth.com/about-us",
                    "title": CustomStrings.privacy_policy,
                  });
                },
                label: CustomStrings.about_us),
            sizeH10(),
            AccountTile(label: CustomStrings.play_store),
            sizeH10(),
            SubAccountTile(onTap: () {}, label: CustomStrings.online_courses),
          ],
        ),
      ),
    ));
  }
}
