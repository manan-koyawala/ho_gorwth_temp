import 'package:intl/intl.dart';
import 'package:udemy_x_ho_growth/utilities/package_export.dart';
import 'package:udemy_x_ho_growth/models/my_course_details_model.dart';

class QuizResultScreenTemp extends StatelessWidget
    with text_with_button, utils {
  QuizResultScreenTemp(
      {super.key, required this.questions, required this.quizDetails});
  final List<MyCourseDetailsQuestions> questions;
  final MyCourseDetailsQuiz quizDetails;

  final date = DateFormat('dd MMMM yyyy').format(DateTime.now());

  String getScore() {
    return quizDetails.questions
        .where((q) => q.answers.first == q.selectedAnswer)
        .length
        .toString();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return PopScope(
      canPop: false,
      child: SafeArea(
          child: Scaffold(
        backgroundColor: theme.canvasColor,
        body: CP(
          h: 16,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              CustomAppBar(
                title: quizDetails.title,
                fontWeight: 4,
              ),
              Expanded(
                  child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(vertical: 30),
                      width: getScreenWidth(context),
                      decoration: BoxDecoration(
                          border: Border.all(color: theme.focusColor),
                          borderRadius: radius(10)),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          sizeH10(),
                          text(
                            text: "${CustomStrings.submitted_on} $date",
                            fontSize: 16,
                            textColor: theme.cardColor,
                          ),
                          sizeH(30),
                          text(
                              text:
                                  "${CustomStrings.your_score} : ${getScore()}",
                              fontSize: 25,
                              textColor: theme.cardColor,
                              fontWeight: 7)
                        ],
                      ),
                    ),
                    sizeH25(),
                    Container(
                      padding: const EdgeInsets.symmetric(
                          vertical: 20, horizontal: 16),
                      width: getScreenWidth(context),
                      decoration: BoxDecoration(
                          border: Border.all(color: theme.focusColor),
                          borderRadius: radius(10)),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          text(
                            text: CustomStrings.quiz_summary,
                            fontSize: 22,
                            fontWeight: 5,
                            textColor: theme.cardColor,
                          ),
                          ...quizDetails.questions
                              .asMap()
                              .map((index, question) {
                            return MapEntry(
                              index,
                              QuizAnswerSummary(
                                question_id: (index + 1).toString(),
                                question: question.question,
                                selected_answer: question.answers.first,
                                correct_answer: question.selectedAnswer,
                              ),
                            );
                          }).values
                        ],
                      ),
                    ),
                  ],
                ),
              )),
              CP(
                v: 16,
                child: Row(
                  children: [
                    Expanded(
                      child: ThemeButton(
                        onTap: () {
                          Navigation.pop();
                          Navigation.pop();
                        },
                        label: CustomStrings.continue_learning,
                        borderRadius: 5,
                      ),
                    ),
                  ],
                ),
              )
            ],
          ),
        ),
      )),
    );
  }
}
