import 'course_content.dart';
import 'package:flutter/cupertino.dart';
import '../../utilities/package_export.dart';

class CourseIncludes extends StatelessWidget with text_with_button, utils {
  const CourseIncludes({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        text(
          text: CustomStrings.header_course_include,
          fontSize: 20,
          fontWeight: 7,
          textColor: theme.cardColor,
        ),
        sizeH10(),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            CourseContent(
                icon: CupertinoIcons.play_rectangle,
                label: "3 total hours on-demand video"),
            CourseContent(icon: CupertinoIcons.doc, label: "Support Files"),
            CourseContent(icon: Icons.article, label: "9 Articles"),
            CourseContent(
                icon: CupertinoIcons.infinite, label: "Full lifetime access"),
            CourseContent(
                icon: Icons.tv, label: "Access on mobile, desktop, and TV"),
            CourseContent(
                icon: Icons.present_to_all, label: "Certificate of Completion"),
          ],
        ),
      ],
    );
  }
}
