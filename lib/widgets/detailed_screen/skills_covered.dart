import '../../utilities/package_export.dart';
import 'package:udemy_x_ho_growth/models/course_details_model.dart';

class SkillsCovered extends StatelessWidget with text_with_button, utils {
  const SkillsCovered({
    super.key,
    required this.courseSkills,
  });

  final List<CourseSkills> courseSkills;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        text(
          text: CustomStrings.header_skills_covered,
          fontSize: 20,
          fontWeight: 7,
          textColor: theme.cardColor,
        ),
        sizeH10(),
        ListView.builder(
          padding: const EdgeInsets.all(0),
          physics: NeverScrollableScrollPhysics(),
          shrinkWrap: true,
          itemCount: courseSkills.length,
          itemBuilder: (context, index) {
            CourseSkills skill = courseSkills[index];
            return CourseContent(
                icon: Icons.circle, iconSize: 12, label: skill.name);
          },
        ),
      ],
    );
  }
}
