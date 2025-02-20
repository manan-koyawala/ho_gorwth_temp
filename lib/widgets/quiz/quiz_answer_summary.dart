import 'package:udemy_x_ho_growth/utilities/package_export.dart';

class QuizAnswerSummary extends StatelessWidget with text_with_button, utils {
  const QuizAnswerSummary(
      {super.key,
      required this.question_id,
      required this.question,
      required this.selected_answer,
      required this.correct_answer});

  final String question_id;
  final String question;
  final String selected_answer;
  final String correct_answer;

  @override
  Widget build(BuildContext context) {
    bool answerCorrect = selected_answer == correct_answer;
    final theme = Theme.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        sizeH25(),
        text(
          text: "${CustomStrings.question} $question_id",
          fontSize: 18,
          textColor: theme.focusColor,
        ),
        sizeH10(),
        text(
          text: question,
          fontSize: 16,
          textColor: theme.cardColor,
        ),
        sizeH25(),
        text(
          text: CustomStrings.selected_answer,
          fontSize: 18,
          textColor: theme.focusColor,
        ),
        sizeH10(),
        text(
          text: correct_answer == ""
              ? CustomStrings.not_selected
              : correct_answer,
          fontSize: 18,
          textColor: answerCorrect ? CustomColors.green : CustomColors.red,
        ),
        sizeH25(),
        text(
          text: CustomStrings.correct_answer,
          fontSize: 18,
          textColor: theme.focusColor,
        ),
        sizeH10(),
        text(
          text: selected_answer,
          fontSize: 18,
          textColor: CustomColors.green,
        ),
      ],
    );
  }
}
