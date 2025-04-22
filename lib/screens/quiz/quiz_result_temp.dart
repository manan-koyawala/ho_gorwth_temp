import 'package:intl/intl.dart';
import 'package:udemy_x_ho_growth/utilities/package_export.dart';
import 'package:udemy_x_ho_growth/models/get_quiz_result_model.dart';
import 'package:udemy_x_ho_growth/models/my_course_details_model.dart';
import 'package:udemy_x_ho_growth/widgets/quiz/quiz_result_loading.dart';
import 'package:udemy_x_ho_growth/widgets/quiz/quiz_result_refresh.dart';
import 'package:udemy_x_ho_growth/controllers/bloc/get_quiz_result/get_quiz_result_bloc.dart';
import 'package:udemy_x_ho_growth/controllers/bloc/get_quiz_result/get_quiz_result_event.dart';
import 'package:udemy_x_ho_growth/controllers/bloc/get_quiz_result/get_quiz_result_state.dart';

class QuizResultScreenTemp extends StatelessWidget
    with text_with_button, utils {
  QuizResultScreenTemp({
    super.key,
    required this.questions,
    required this.quizDetails,
    required this.courseId,
    required this.sectionId,
    required this.lessonId,
    required this.quizId,
    required this.isTimeUp,
  });
  final List<MyCourseDetailsQuestions> questions;
  final MyCourseDetailsQuiz quizDetails;
  final String courseId;
  final String sectionId;
  final String lessonId;
  final String quizId;
  final bool isTimeUp;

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
          body: BlocProvider<GetQuizResultBloc>(
            create: (context) => GetQuizResultBloc()
              ..add(GetQuizResultLoadEvent(
                  courseId: courseId,
                  sectionId: sectionId,
                  lessonId: lessonId,
                  quizId: quizId)),
            child: BlocConsumer<GetQuizResultBloc, GetQuizResultState>(
              listener: (context, state) {},
              builder: (context, state) {
                if (state is GetQuizResultNoInternetState) {
                  toast(CustomStrings.no_internet);
                  return QuizResultRefresh(onRefresh: () {
                    context.read<GetQuizResultBloc>().add(
                        GetQuizResultLoadEvent(
                            courseId: courseId,
                            sectionId: sectionId,
                            lessonId: lessonId,
                            quizId: quizId));
                  });
                } else if (state is GetQuizResultLoadingState) {
                  printDebug(">>> loading...");
                  return QuizResultLoading();
                } else if (state is GetQuizResultLoadedState) {
                  printDebug(">>> ${state.quizResultModel.details.courseId}");
                  printDebug(">>> got the data");
                  GetQuizResultDetailsModel details =
                      state.quizResultModel.details;
                  int totalQ = details.questionAnswer.length;
                  printDebug(">>>courseid ${details.courseId}");
                  printDebug(">>>id ${details.id}");
                  printDebug(">>>isSubmit ${details.isSubmit}");
                  printDebug(">>>lessonid ${details.lessonId}");
                  printDebug(">>>quizsubmittime ${details.quizSubmitTime}");
                  printDebug(">>>Question ${details.questionAnswer.length}");
                  double totalMarks = 0;

                  printDebug(
                      ">>> required percentage ${quizDetails.eligibleMarksForCertificate}");

                  double percentageRequired =
                      quizDetails.eligibleMarksForCertificate.toDouble();
                  double totalPossibleMarks = 0;
                  double obtainedPercentage = 0;

                  for (var q in details.questionAnswer) {
                    int totalMark =
                        int.parse(q.mark); // Convert string mark to integer

                    q.answers.sort();
                    q.correctAnswer.sort();

                    if (q.answers.isEmpty) {
                      continue; // Skip if no answer is selected
                    }

                    if (q.answers.length == q.correctAnswer.length &&
                        q.answers.every(
                            (answer) => q.correctAnswer.contains(answer))) {
                      totalMarks +=
                          totalMark; // Full marks if answers match exactly
                      continue;
                    }

                    // Partial marks based on correct selections
                    int correctSelections = q.answers
                        .where((answer) => q.correctAnswer.contains(answer))
                        .length;

                    totalMarks += (totalMark *
                        (correctSelections / q.correctAnswer.length));

                    totalPossibleMarks = details.questionAnswer.fold(
                        0,
                        (sum, q) =>
                            sum + int.parse(q.mark)); // Sum of all marks
                    obtainedPercentage = (totalMarks / totalPossibleMarks) *
                        100; // Calculate obtained percentage

                    printDebug(">>>Quiz Submit time ${details.quizSubmitTime}");
                  }
                  return CP(
                    h: 16,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(
                            child: Container(
                          alignment: Alignment.center,
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              text(
                                text: "Submitted on ${details.quizSubmitTime}",
                                fontSize: 18,
                                textColor: theme.focusColor,
                              ),
                              sizeH25(),
                              text(
                                  text:
                                      "Previous score : ${formatMarks(totalMarks)}/$totalQ",
                                  fontSize: 22,
                                  textColor: theme.cardColor,
                                  fontWeight: 7),
                              sizeH25(),
                              if (isTimeUp)
                                text(
                                    text: "Time's Up",
                                    fontSize: 22,
                                    fontWeight: 7,
                                    textColor: Colors.red),
                              (quizDetails.eligibleMarksForCertificate > 0 &&
                                      obtainedPercentage >= percentageRequired)
                                  ? text(
                                      text:
                                          "Required Percentage is ${quizDetails.eligibleMarksForCertificate.toString()}%",
                                      fontSize: 20,
                                      textColor: theme.focusColor,
                                      fontWeight: 7)
                                  : Container(),
                            ],
                          ),
                        )),
                        // CP(
                        //   v: 16,
                        //   child: Row(
                        //     children: [
                        //       Expanded(
                        //         child: ThemeButton(
                        //           onTap: () {
                        //             context.read<GetQuizResultBloc>().add(
                        //                 GetQuizResultLoadEvent(
                        //                     courseId: courseId,
                        //                     sectionId: sectionId,
                        //                     lessonId: lessonId,
                        //                     quizId: quizId));
                        //           },
                        //           label: CustomStrings.continue_learning,
                        //           borderRadius: 5,
                        //         ),
                        //       ),
                        //     ],
                        //   ),
                        // ),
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
                  );
                } else if (state is GetQuizResultErrorState) {
                  printDebug(">>> error occured ${state.errorMessage}");
                  return QuizResultRefresh(onRefresh: () {
                    context.read<GetQuizResultBloc>().add(
                        GetQuizResultLoadEvent(
                            courseId: courseId,
                            sectionId: sectionId,
                            lessonId: lessonId,
                            quizId: quizId));
                  });
                }
                return QuizResultRefresh(onRefresh: () {
                  context.read<GetQuizResultBloc>().add(GetQuizResultLoadEvent(
                      courseId: courseId,
                      sectionId: sectionId,
                      lessonId: lessonId,
                      quizId: quizId));
                });
              },
            ),
          ),
        ),
      ),
    );
  }
}
