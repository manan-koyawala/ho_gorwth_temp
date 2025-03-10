import '../../utilities/package_export.dart';

class CourseContent extends StatelessWidget with text_with_button, utils {
  const CourseContent(
      {super.key, required this.icon, required this.label, this.iconSize});
  final IconData icon;
  final String label;
  final double? iconSize;
  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Column(
      children: [
        Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            CP(
              // v: 7,
              child: Icon(
                icon,
                color: theme.focusColor,
                size: iconSize ?? 18,
              ),
            ),
            sizeW10(),
            Expanded(
              child: text(
                  text: label,
                  fontSize: 16,
                  textColor: theme.focusColor,
                  softWrap: true),
            )
          ],
        ),
      ],
    );
  }
}
