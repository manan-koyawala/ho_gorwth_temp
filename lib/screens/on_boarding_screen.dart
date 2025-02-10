import '../models/pages.dart';
import '../widgets/on_boarding_screen/dot_indicator.dart';
import 'package:udemy_x_ho_growth/utilities/package_export.dart';
import 'package:udemy_x_ho_growth/widgets/on_boarding_screen/body.dart';
import 'package:udemy_x_ho_growth/widgets/on_boarding_screen/page_view.dart';

class OnBoardingScreen extends StatelessWidget with text_with_button, utils {
  OnBoardingScreen({super.key});

  List<Pages> pages = [
    Pages(
        title: CustomStrings.pageTitle1,
        body: CustomStrings.pageBody1,
        image: CustomImages.on_boarding_image1_light),
    Pages(
        title: CustomStrings.pageTitle2,
        body: CustomStrings.pageBody2,
        image: CustomImages.on_boarding_image2_light),
    Pages(
        title: CustomStrings.pageTitle3,
        body: CustomStrings.pageBody3,
        image: CustomImages.on_boarding_image3_light),
  ];

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return SafeArea(
      child: Scaffold(
        backgroundColor: theme.canvasColor,
        body: Column(
          children: [
            Expanded(
              child: Stack(
                alignment: Alignment.center,
                children: [
                  PageViewWidget(
                      pages: pages), // pageview.builder for multiple pages
                  DotIndicator(), // shows page indicator
                ],
              ),
            ),
            Body() // shows title and sub-title
          ],
        ),
      ),
    );
  }
}
