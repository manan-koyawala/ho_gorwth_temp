import 'package:udemy_x_ho_growth/utilities/package_export.dart';

class QuizSection extends StatelessWidget with text_with_button {
  const QuizSection(
      {super.key,
      required this.number,
      required this.title,
      required this.onTap});

  final int number;
  final String title;
  final Function(int) onTap;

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
            "Quiz - 5 questions",
            style: TextStyle(color: theme.focusColor),
          ),
          trailing: Icon(Icons.quiz, color: theme.hintColor),
        ),
      ),
    );
  }
}
