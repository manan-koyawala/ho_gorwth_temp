import 'course_content.dart';
import '../../utilities/package_export.dart';

class Requirements extends StatelessWidget with text_with_button, utils {
  const Requirements({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        text(
          text: CustomStrings.header_requirement,
          fontSize: 20,
          fontWeight: 5,
          textColor: theme.cardColor,
        ),
        sizeH10(),
        CourseContent(
            icon: Icons.circle,
            iconSize: 10,
            label: "Some language skills in language other than English"),
        CourseContent(
            icon: Icons.circle,
            iconSize: 10,
            label: "Some language skills in language other than English"),
      ],
    );
  }
}
