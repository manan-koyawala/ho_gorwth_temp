import 'package:udemy_x_ho_growth/utilities/package_export.dart';
import 'package:udemy_x_ho_growth/models/my_course_details_model.dart';

class QuizRulesScreenTemp extends StatelessWidget with text_with_button, utils {
  const QuizRulesScreenTemp({
    super.key,
    required this.quizDetails,
    required this.courseId,
    required this.sectionId,
    required this.lessonId,
    required this.buildContext,
    required this.eligiblePercentageForCertificate,
  });

  final MyCourseDetailsQuiz quizDetails;
  final String courseId;
  final String sectionId;
  final String lessonId;
  final BuildContext buildContext;
  final double eligiblePercentageForCertificate;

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
            title: quizDetails.title,
            fontWeight: 4,
          ),
          Expanded(
              child: CP(
            h: 16,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                text(
                  text: quizDetails.title,
                  fontSize: 25,
                  textColor: theme.cardColor,
                  fontWeight: 7,
                ),
                sizeH10(),
                text(
                  text:
                      "${quizDetails.questions.length} ${CustomStrings.questions}",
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
                          label: quizDetails.hasTimeLimit
                              ? "The Duration of the quiz is ${formatQuizTime(quizDetails.duration.toInt())} minute."
                              : "The quiz has no time limit."),
                      sizeH10(),
                      CourseContent(
                          iconSize: 8,
                          icon: Icons.circle,
                          label:
                              "The quiz will have ${quizDetails.questions.length} questions."),
                      sizeH10(),
                      CourseContent(
                          iconSize: 8,
                          icon: Icons.circle,
                          maxLines: 2,
                          label: CustomStrings.quiz_rule_3),
                      sizeH10(),
                      CourseContent(
                          iconSize: 8,
                          icon: Icons.circle,
                          maxLines: 2,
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
                Navigation.pushNamedReplacementArgs(quizQuestionScreenTemp, {
                  "quizDetails": quizDetails,
                  "courseId": courseId,
                  "sectionId": sectionId,
                  "lessonId": lessonId,
                  "buildContext": buildContext,
                  "eligiblePercentageForCertificate":
                      eligiblePercentageForCertificate,
                });
              },
              label: CustomStrings.start_quiz,
            ),
          )
        ],
      ),
    ));
  }
}
