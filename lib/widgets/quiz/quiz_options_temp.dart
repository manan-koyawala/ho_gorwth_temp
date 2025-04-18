import 'package:udemy_x_ho_growth/widgets/checkbox_widget.dart';
import 'package:udemy_x_ho_growth/utilities/package_export.dart';
import 'package:udemy_x_ho_growth/models/my_course_details_model.dart';

class QuizOptionsTemp extends StatelessWidget with utils, text_with_button {
  const QuizOptionsTemp(
      {super.key,
      required this.optionLabel,
      required this.onSelect,
      required this.question});

  final String optionLabel;
  final VoidCallback onSelect;
  final MyCourseDetailsQuestions question;

  @override
  Widget build(BuildContext context) {
    bool isSelected = question.hasMultipleAnswers
        ? (question.selectedMultipleAnswers?.contains(optionLabel) ?? false)
        : optionLabel == question.selectedAnswer;
    final theme = Theme.of(context);
    return Padding(
      padding: const EdgeInsets.only(bottom: 20),
      child: inkWell(
        onTap: onSelect,
        r: 5,
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
          width: getScreenWidth(context),
          decoration: BoxDecoration(
              borderRadius: radius(5),
              border: Border.all(
                  color: isSelected ? theme.hintColor : theme.cardColor,
                  width: isSelected ? 1.5 : 1)),
          child: Row(
            children: [
              question.hasMultipleAnswers
                  ? CheckBoxWidget(isSelected: isSelected)
                  : RadioWidget(isSelected: isSelected),
              sizeW(15),
              Expanded(
                child: text(
                  text: optionLabel,
                  fontSize: 16,
                  textColor: theme.cardColor,
                  fontWeight: 5,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
