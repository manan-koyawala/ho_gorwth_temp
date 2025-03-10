import 'package:udemy_x_ho_growth/utilities/package_export.dart';

class VideoSection extends StatelessWidget with text_with_button {
  const VideoSection(
      {super.key,
      required this.number,
      required this.title,
      required this.onTap,
      required this.duration});

  final int number;
  final String title;
  final Function(int) onTap;
  final String duration;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return inkWell(
      onTap: () => onTap(number),
      child: Padding(
        padding: const EdgeInsets.only(left: 16),
        child: ListTile(
          contentPadding: const EdgeInsets.all(0),
          leading: Text(
            "$number",
            style: TextStyle(
              color: theme.cardColor,
              fontSize: 18,
            ),
          ),
          title: Text(
            title,
            style: TextStyle(color: theme.cardColor),
          ),
          subtitle: Text(
            "Video - $duration mins",
            style: TextStyle(color: theme.focusColor),
          ),
          trailing: Icon(Icons.play_circle_outline, color: theme.hintColor),
        ),
      ),
    );
  }
}
