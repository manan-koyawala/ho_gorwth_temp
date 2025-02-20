import 'package:udemy_x_ho_growth/utilities/package_export.dart';

class QuizOptions extends StatelessWidget with utils, text_with_button {
  const QuizOptions(
      {super.key,
      required this.optionLabel,
      required this.onSelect,
      required this.question});

  final String optionLabel;
  final VoidCallback onSelect;
  final Questions question;

  @override
  Widget build(BuildContext context) {
    bool isSelected = optionLabel == question.selected_answer;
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
              RadioWidget(isSelected: isSelected),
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
