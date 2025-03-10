import 'package:flutter/cupertino.dart';
import '../../utilities/package_export.dart';

class CourseIncludes extends StatelessWidget with text_with_button, utils {
  const CourseIncludes(
      {super.key,
      required this.hasCertificate,
      required this.articles,
      required this.quizs});

  final bool hasCertificate;
  final int articles;
  final int quizs;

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
            if (quizs > 0)
              CourseContent(
                  icon: Icons.quiz, label: "$quizs ${CustomStrings.quiz}"),
            if (articles > 0)
              CourseContent(
                  icon: Icons.description,
                  label: "$articles ${CustomStrings.article}"),
            CourseContent(
                icon: CupertinoIcons.infinite,
                label: CustomStrings.full_lifetime_access),
            if (hasCertificate)
              CourseContent(
                  icon: Icons.present_to_all,
                  label: CustomStrings.certificate_of_complete),
          ],
        ),
      ],
    );
  }
}
