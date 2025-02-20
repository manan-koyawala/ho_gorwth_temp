import 'package:udemy_x_ho_growth/utilities/package_export.dart';

class QuizRulesScreen extends StatelessWidget with text_with_button, utils {
  const QuizRulesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return SafeArea(
        child: Scaffold(
      backgroundColor: theme.canvasColor,
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CustomAppBar(
            showBack: true,
            title: "Flutter Quiz 1",
            fontWeight: 4,
          ),
          Expanded(
              child: CP(
            h: 16,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                text(
                  text: "Flutter Quiz 1",
                  fontSize: 25,
                  textColor: theme.cardColor,
                  fontWeight: 7,
                ),
                sizeH10(),
                text(
                  text:
                      "${CustomStrings.quiz} 1 | 5 ${CustomStrings.questions}",
                  fontSize: 16,
                  textColor: theme.cardColor,
                ),
                sizeH25(),
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                  width: getScreenWidth(context),
                  decoration: BoxDecoration(
                    color: theme.brightness == Brightness.light
                        ? Colors.grey.shade200
                        : CustomColors.greyDark,
                    borderRadius: radius(20),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      text(
                          text: CustomStrings.quiz_rules,
                          fontSize: 20,
                          textColor: theme.cardColor),
                      sizeH10(),
                      CourseContent(
                          iconSize: 8,
                          icon: Icons.circle,
                          label: CustomStrings.quiz_rule_1),
                      sizeH10(),
                      CourseContent(
                          iconSize: 8,
                          icon: Icons.circle,
                          label: CustomStrings.quiz_rule_2),
                      sizeH10(),
                      CourseContent(
                          iconSize: 8,
                          icon: Icons.circle,
                          label: CustomStrings.quiz_rule_3),
                      sizeH10(),
                      CourseContent(
                          iconSize: 8,
                          icon: Icons.circle,
                          label: CustomStrings.quiz_rule_4),
                      sizeH25(),
                    ],
                  ),
                )
              ],
            ),
          )),
          CP(
            v: 16,
            h: 16,
            child: ThemeButton(
              borderRadius: 5,
              onTap: () {
                Navigation.pushNamedReplacement(quizQuestionScreen);
              },
              label: CustomStrings.start_quiz,
            ),
          )
        ],
      ),
    ));
  }
}
