import 'dart:async';
import 'package:flutter/cupertino.dart';
import 'package:udemy_x_ho_growth/utilities/package_export.dart';
import 'package:udemy_x_ho_growth/models/my_course_details_model.dart';
import 'package:udemy_x_ho_growth/widgets/quiz/quiz_options_temp.dart';

class QuizQuestionsScreenTemp extends StatefulWidget {
  const QuizQuestionsScreenTemp({super.key, required this.quizDetails});

  final MyCourseDetailsQuiz quizDetails;

  @override
  State<QuizQuestionsScreenTemp> createState() => _QuizQuestionsScreenState();
}

class _QuizQuestionsScreenState extends State<QuizQuestionsScreenTemp>
    with text_with_button, utils {
  int currentQuestionIndex = 0;
  Timer? _timer;
  int _start = 0;
  late MyCourseDetailsQuiz quizDetails;

  @override
  void initState() {
    quizDetails = widget.quizDetails;
    quizDetails = MyCourseDetailsQuiz(
      id: quizDetails.id,
      reattemptLimit: quizDetails.reattemptLimit,
      status: quizDetails.status,
      totalMarks: quizDetails.totalMarks,
      type: quizDetails.type,
      title: quizDetails.title,
      hasTimeLimit: quizDetails.hasTimeLimit,
      duration: quizDetails.duration,
      questions: quizDetails.questions
          .map((question) => question.copyWith(selectedAnswer: ""))
          .toList(),
    );

    if (quizDetails.hasTimeLimit) {
      timer();
    }
    _start = quizDetails.duration.toInt();
    super.initState();
  }

  @override
  void dispose() {
    cancelTimer();
    super.dispose();
  }

  void cancelTimer() {
    printD(">>> Cancel Timer called");
    _timer!.cancel();
  }

  String formatTime(int totalSeconds) {
    int minutes = totalSeconds ~/ 60;
    int seconds = totalSeconds % 60;

    return '${minutes.toString().padLeft(2, '0')}:${seconds.toString().padLeft(2, '0')}';
  }

  timer() {
    const oneSec = Duration(seconds: 1);
    _timer = Timer.periodic(
      oneSec,
      (Timer timer) {
        if (_start == 0) {
          onSubmit();
          setState(() {
            timer.cancel();
          });
        } else {
          setState(() {
            _start--;
          });
        }
      },
    );
  }

  bool isAnswerSelected = false;
  @override
  Widget build(BuildContext context) {
    MyCourseDetailsQuestions currentQuestion =
        quizDetails.questions[currentQuestionIndex];
    isAnswerSelected = currentQuestion.selectedAnswer == "";

    final theme = Theme.of(context);
    return PopScope(
      canPop: false,
      child: SafeArea(
          child: Scaffold(
        backgroundColor: theme.canvasColor,
        body: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            CP(
              h: 16,
              child: CustomAppBar(
                title: quizDetails.title,
                fontWeight: 4,
              ),
            ),
            Expanded(
                child: CP(
              h: 16,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  sizeH25(),
                  Row(
                    mainAxisAlignment: quizDetails.hasTimeLimit
                        ? MainAxisAlignment.spaceBetween
                        : MainAxisAlignment.end,
                    children: [
                      quizDetails.hasTimeLimit
                          ? Row(
                              children: [
                                Icon(
                                  CupertinoIcons.clock,
                                  size: 28,
                                ),
                                sizeW10(),
                                text(
                                  text: formatTime(_start),
                                  fontSize: 22,
                                  textColor: theme.cardColor,
                                  fontWeight: 7,
                                )
                              ],
                            )
                          : Container(),
                      text(
                        text:
                            "${CustomStrings.que} : ${currentQuestionIndex + 1} ${CustomStrings.of} ${quizDetails.questions.length}",
                        fontSize: 14,
                        textColor: theme.cardColor,
                      )
                    ],
                  ),
                  sizeH25(),
                  text(
                    text:
                        "${CustomStrings.questions} : ${currentQuestionIndex + 1}",
                    fontSize: 18,
                    textColor: theme.cardColor,
                    fontWeight: 5,
                  ),
                  Expanded(
                    child: ListView(
                      shrinkWrap: true,
                      children: [
                        sizeH10(),
                        text(
                          text: currentQuestion.question,
                          fontSize: 20,
                          maxLines: 5,
                          textColor: theme.cardColor,
                          fontWeight: 7,
                        ),
                        sizeH25(),
                        ...currentQuestion.options.map((option) {
                          return QuizOptionsTemp(
                            question: currentQuestion,
                            optionLabel: option.optionText,
                            onSelect: () {
                              setState(() {
                                quizDetails.questions[currentQuestionIndex] =
                                    currentQuestion.copyWith(
                                        selectedAnswer: option.optionText);
                                isAnswerSelected = true;
                              });
                            },
                          );
                        })
                      ],
                    ),
                  )
                ],
              ),
            )),
            Divider(
              color: theme.cardColor,
            ),
            CP(
              v: 10,
              h: 16,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  currentQuestionIndex == 0
                      ? Container()
                      : Expanded(
                          child: AddToCart(
                            onTap: previousQuizQuestion,
                            label: CustomStrings.previous_question,
                            borderRadius: 5,
                          ),
                        ),
                  sizeW10(),
                  currentQuestionIndex == quizDetails.questions.length - 1
                      ? Expanded(
                          child: ThemeButton(
                            disableColor: isAnswerSelected
                                ? CustomColors.buttonDisable
                                : null,
                            onDisable: onDisable,
                            onTap: onSubmit,
                            label: CustomStrings.submit,
                            fontSize: 16,
                            borderRadius: 5,
                          ),
                        )
                      : Expanded(
                          child: ThemeButton(
                            disableColor: isAnswerSelected
                                ? CustomColors.buttonDisable
                                : null,
                            onDisable: onDisable,
                            onTap: nextQuizQuestion,
                            label: CustomStrings.next_question,
                            fontSize: 16,
                            borderRadius: 5,
                          ),
                        ),
                ],
              ),
            ),
            sizeH(5),
          ],
        ),
      )),
    );
  }

  void onDisable() {
    toast(CustomStrings.please_select_answer);
  }

  void nextQuizQuestion() {
    if (currentQuestionIndex < quizDetails.questions.length - 1) {
      setState(() {
        currentQuestionIndex++;
      });
    }
  }

  void previousQuizQuestion() {
    if (currentQuestionIndex > 0) {
      setState(() {
        currentQuestionIndex--;
      });
    }
  }

  void onSubmit() {
    if (quizDetails.hasTimeLimit) {
      cancelTimer();
    }
    Navigation.pushNamedArgs(quizResultScreenTemp, {
      CustomStrings.questions.toLowerCase(): quizDetails.questions,
      "quizDetails": quizDetails,
    });
  }
}
