import 'package:udemy_x_ho_growth/utilities/package_export.dart';

class QuizResultRefresh extends StatelessWidget with utils, text_with_button {
  const QuizResultRefresh({
    super.key,
    required this.onRefresh,
  });

  final VoidCallback onRefresh;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return CP(
      h: 16,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          text(
              text: CustomStrings.err_load_quiz_result,
              fontSize: 22,
              fontWeight: 7,
              textColor: theme.cardColor),
          sizeH25(),
          CP(
            v: 16,
            child: Row(
              children: [
                Expanded(
                  child: ThemeButton(
                    onTap: onRefresh,
                    label: CustomStrings.refresh_result,
                    borderRadius: 5,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
