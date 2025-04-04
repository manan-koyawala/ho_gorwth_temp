import 'package:udemy_x_ho_growth/utilities/package_export.dart';

class VideoSection extends StatelessWidget with text_with_button, utils {
  const VideoSection(
      {super.key,
      required this.number,
      required this.title,
      required this.onTap,
      required this.duration,
      required this.isCompleted});

  final int number;
  final String title;
  final Function(int) onTap;
  final String duration;
  final bool isCompleted;
  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return inkWell(
      onTap: () => onTap(number),
      child: Padding(
        padding: const EdgeInsets.only(left: 16),
        child: ListTile(
          contentPadding: EdgeInsets.zero,
          leading: Text(
            "$number",
            style: TextStyle(
              color: theme.cardColor,
              fontSize: 18,
            ),
          ),
          title: Row(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              isCompleted
                  ? Padding(
                      padding: const EdgeInsets.only(right: 5),
                      child: Icon(
                        Icons.check_circle_outline_outlined,
                        color: CustomColors.primaryColor,
                        size: 20,
                      ),
                    )
                  : Container(),
              Expanded(
                  child: text(
                text: title,
                maxLines: 2,
                fontSize: 16,
                textColor: theme.cardColor,
              ))
            ],
          ),
          subtitle: Row(
            children: [
              Icon(
                Icons.subtitles,
                color: CustomColors.primaryColor,
                size: 20,
              ),
              sizeW(5),
              Text(
                "Video - $duration mins",
                style: TextStyle(color: theme.focusColor),
              ),
            ],
          ),
          trailing: Icon(Icons.play_circle_outline, color: theme.hintColor),
        ),
      ),
    );
  }
}
