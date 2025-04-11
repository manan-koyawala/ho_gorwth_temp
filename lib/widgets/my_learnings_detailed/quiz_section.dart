import 'package:udemy_x_ho_growth/utilities/package_export.dart';

class DetailsQuizSection extends StatelessWidget with text_with_button, utils {
  const DetailsQuizSection(
      {super.key,
      required this.number,
      required this.title,
      required this.onTap,
      required this.isCompleted,
      required this.duration,
      required this.hasTimeLimit,
      required this.isSelected,
      required this.isLock});

  final int number;
  final String title;
  final Function(int) onTap;
  final bool isCompleted;
  final int duration;
  final bool hasTimeLimit;
  final bool isSelected;
  final bool isLock;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return inkWell(
      onTap: () => onTap(number),
      child: Container(
        color: isSelected
            ? getLessonSelectedColor(theme.brightness == Brightness.light)
            : theme.canvasColor,
        child: Padding(
          padding: const EdgeInsets.only(left: 32, right: 16),
          child: ListTile(
            contentPadding: const EdgeInsets.all(0),
            leading: Text(
              "$number",
              style: TextStyle(
                color: theme.cardColor,
                fontSize: 18,
              ),
            ),
            title: Row(
              children: [
                isCompleted
                    ? Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Icon(
                            Icons.check_circle_outline_outlined,
                            color: CustomColors.primaryColor,
                            size: 20,
                          ),
                          sizeW(5),
                        ],
                      )
                    : Container(),
                Expanded(
                  child: Text(
                    title,
                    style: TextStyle(color: theme.cardColor),
                  ),
                ),
              ],
            ),
            subtitle: Text(
              !hasTimeLimit
                  ? "Quiz - No time limit"
                  : "Quiz - ${formatTime(duration)} min",
              style: TextStyle(color: theme.focusColor),
            ),
            trailing: isLock
                ? Icon(
                    Icons.lock,
                    color: theme.hintColor,
                  )
                : Icon(Icons.quiz, color: theme.hintColor),
          ),
        ),
      ),
    );
  }
}
