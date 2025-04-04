import 'package:udemy_x_ho_growth/utilities/package_export.dart';

class QuizSection extends StatelessWidget with text_with_button, utils {
  const QuizSection(
      {super.key,
      required this.number,
      required this.title,
      required this.onTap,
      required this.isCompleted});

  final int number;
  final String title;
  final Function(int) onTap;
  final bool isCompleted;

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
          title: Row(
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
          subtitle: Text(
            CustomStrings.view_quiz,
            style: TextStyle(color: theme.focusColor),
          ),
          trailing: Icon(Icons.quiz, color: theme.hintColor),
        ),
      ),
    );
  }
}
