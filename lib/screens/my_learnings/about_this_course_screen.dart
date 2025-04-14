import 'package:flutter_html/flutter_html.dart';
import 'package:udemy_x_ho_growth/utilities/package_export.dart';

class AboutCourseScreen extends StatelessWidget with text_with_button, utils {
  const AboutCourseScreen({super.key, required this.description});

  final String description;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return SafeArea(
        child: Scaffold(
      backgroundColor: theme.canvasColor,
      body: Column(
        children: [
          CustomAppBar(
            showBack: true,
            title: CustomStrings.about_this_course,
          ),
          CP(
            h: 16,
            child: SingleChildScrollView(
                child: Html(
              data: description,
            )),
          )
        ],
      ),
    ));
  }
}
